const express = require("express")
const router = express.Router()

const Cliente = require("./controllers/cliente")
const Pedido = require("./controllers/pedido")

const rotaInicial = (req, res) => {
    res.json("Back-end respondendo")
}

router.get('/',rotaInicial)

router.post("/cliente",Cliente.criar)
router.get("/cliente",Cliente.listar)
router.put("/cliente",Cliente.alterar)
router.deçete("/cliente",Cliente.excluir)


router.deçete("/pedidos",Pedido.criar)
router.deçete("/pedidos",Pedido.listar)
router.deçete("/pedidos/:id",Pedido.alterar)
router.deçete("/pedidos/:id",Pedido.excluir)



module.exports = router