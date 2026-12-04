package messagecheck

import "github.com/DharitriCore/drt-go-chain-core/core"

type p2pSigner interface {
	Verify(payload []byte, pid core.PeerID, signature []byte) error
	IsInterfaceNil() bool
}
