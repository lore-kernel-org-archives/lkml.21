Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.85.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672727;
	b=VyM93YrjGyabO/aTNMCcwIJF6UwD3GWUQrQumYkvyCYeddaLcDrMWvYRXjFQJgg4rUDI
	 vMq8IrVulqCLn8QBr4QDknNgTOOtYfE16IOnnfiNe2kgcmdPVg+0PrLYTisHMoGmmxTkj
	 LWmsQTqg5LDpZAZ3hcVmJfRtR1t8DfsXgpTrN4Yg/WmRzFR3v7UoR603QjVJZzwDoE6SJ
	 rARn2TnMflxE9PY0FTADNpJD6RpZ23d3e+K+51ml1jkmzUNDtCILsGIOUjRgPWtHwnF42
	 HUtUstD/XZFRo2aCWbulpmFD6mMHUCtjBiNWGdS1uI+GzQaiRrjOqDPewpO+2S3jrbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672727;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Report-Abuse:Feedback-ID:X-smtpcorp-track;
	bh=S7970b16LysBJd5M2aSERIYaInzxGmw4cxirNHdAUiY=;
	b=jaJeC+YyUW7ZBxTf1lR9pegJWLg7aclj5fuYJ+gNFSdL7WzKixOsH0oC4BePMgMMtNTd
	 wtB9nZIGy6mncP6QIsa73WN8xKzP0dyO63hkTAL4AcQkFZiiFB4FdO31RVArhFv+BsifU
	 oDXuLxLyzPHl3XBlvlXU7AdCb89DbGzL2P385Oplr1ghm7TXWaJwSi84x5gSDtS3dTcwi
	 92M4LyAKnLKfqi8kbG/4PnWmJ2mhvVt++yBF+IOTCTx2BfdQdiebMAjDOSD5ultPg780Q
	 WlMDIcHsE6ikE4M4GHEONncFmmqZFDmOqRWO109p9+4zGslNzpnCoCLC28TRsqnFtAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=danielvonmitschke.com;
	spf=pass smtp.mailfrom=em901383.danielvonmitschke.com;
	dkim=pass header.d=danielvonmitschke.com header.i=@danielvonmitschke.com header.a=rsa-sha256 header.s=s901383 header.b=aX3xaN8p;
	arc=none smtp.remote-ip=158.120.85.99
Received: from e3i355.smtp2go.com (e3i355.smtp2go.com [158.120.85.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B0A606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:45:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B0A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=danielvonmitschke.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em901383.danielvonmitschke.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=danielvonmitschke.com header.i=@danielvonmitschke.com header.a=rsa-sha256 header.s=s901383 header.b=aX3xaN8p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=danielvonmitschke.com; i=@danielvonmitschke.com; q=dns/txt;
 s=s901383; t=1796672718; h=from : subject : to : message-id : date :
 list-unsubscribe : list-unsubscribe-post;
 bh=S7970b16LysBJd5M2aSERIYaInzxGmw4cxirNHdAUiY=;
 b=aX3xaN8pAzfpKA2XuGaacALDMQZvq+3u8ZyHsxSfahFKGNmNcurbJIxXlBd89PB5IE94h
 tuwoLqO3wm7wUe0DjAgOp8kPZhB2RGRKT4vgx8vWE1B0AmL8zlLbbYX76F5F9WGLu7nVD3L
 6Pdkq+UJ65zavOcv+1zsP9yPNtMxFbHaeHjhCvPjhOMxDAkV6Us9Qg+Rqp5Hf7U7IBj5E0u
 JCRJ4uzIZrbf+9dDK7BNlThRN3/JHYDZxM1FFE25NdOqWBTAf9GjAiU9kHRaTVP7sUaHYmb
 tjjDYMaV7UIKkJvN/MkG9IK82JxrxKGCgszd+8nR8Nc69f06v0x/Iplg9JYw==
Received: from [10.27.245.57] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA512__CHACHA20_POLY1305:256:X25519)
	(Exim 4.100.1)
	(envelope-from <hello@danielvonmitschke.com>)
	id 1xaeeB-FnQW0hPkZ2S-j4gz;
	Mon, 07 Dec 2026 19:45:15 +0000
From: Daniel von Mitschke <hello@danielvonmitschke.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Takashi Sakamoto <takaswie@kernel.org>
Cc: linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Daniel von Mitschke <hello@danielvonmitschke.com>
Subject: [PATCH] firewire: sbp2: use coherent DMA for the management ORB login response
Date: Mon,  7 Dec 2026 20:45:10 +0100
Message-ID: <20261207194510.2318-1-hello@danielvonmitschke.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 901383m:901383afVN8WO:901383sMdBUafzE9
X-smtpcorp-track: fdAb8-JXzyRb.rJ1YvpujBLPk.fm0zogS83TW

On systems where DMA is not cache-coherent, logging in to an SBP-2 device
over a PCIe FireWire controller (observed on the Raspberry Pi 5, BCM2712)
fails: the management ORB for the login completes, but the login response
read back by the driver is corrupted. The response carries the command
block agent base address and the login ID, so with a bad response no
further ORBs can be sent and the device never becomes usable.

sbp2_send_management_orb() obtains the response buffer by calling
dma_map_single() on &orb->response, a field embedded in the larger
kmalloc()'d struct sbp2_management_orb that the CPU accesses while the
DMA is in flight. On a non-coherent platform this is unsafe:
&orb->response is not a cache-line exclusive buffer, so the required
cache maintenance can corrupt the DMA'd-in response.

Allocate the response buffer with dma_alloc_coherent() instead, copy it
into orb->response once the ORB has completed, and free it. This makes
login reliable on non-coherent platforms; on cache-coherent platforms
the behaviour is unchanged.

Signed-off-by: Daniel von Mitschke <hello@danielvonmitschke.com>
---
 drivers/firewire/sbp2.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/firewire/sbp2.c b/drivers/firewire/sbp2.c
index 1a19828114cf76..4b163b356063ce 100644
--- a/drivers/firewire/sbp2.c
+++ b/drivers/firewire/sbp2.c
@@ -554,6 +554,7 @@ static int sbp2_send_management_orb(struct sbp2_logical_unit *lu, int node_id,
 	struct sbp2_management_orb *orb;
 	unsigned int timeout;
 	int retval = -ENOMEM;
+	__be32 *resp_coh = NULL;
 
 	if (function == SBP2_LOGOUT_REQUEST && fw_device_is_shutdown(device))
 		return 0;
@@ -563,10 +564,9 @@ static int sbp2_send_management_orb(struct sbp2_logical_unit *lu, int node_id,
 		return -ENOMEM;
 
 	kref_init(&orb->base.kref);
-	orb->response_bus =
-		dma_map_single(device->card->device, &orb->response,
-			       sizeof(orb->response), DMA_FROM_DEVICE);
-	if (dma_mapping_error(device->card->device, orb->response_bus))
+	resp_coh = dma_alloc_coherent(device->card->device,
+				      sizeof(orb->response), &orb->response_bus, GFP_NOIO);
+	if (!resp_coh)
 		goto fail_mapping_response;
 
 	orb->request.response.high = 0;
@@ -634,8 +634,9 @@ static int sbp2_send_management_orb(struct sbp2_logical_unit *lu, int node_id,
 	dma_unmap_single(device->card->device, orb->base.request_bus,
 			 sizeof(orb->request), DMA_TO_DEVICE);
  fail_mapping_request:
-	dma_unmap_single(device->card->device, orb->response_bus,
-			 sizeof(orb->response), DMA_FROM_DEVICE);
+	memcpy(orb->response, resp_coh, sizeof(orb->response));
+	dma_free_coherent(device->card->device, sizeof(orb->response),
+			  resp_coh, orb->response_bus);
  fail_mapping_response:
 	if (response)
 		memcpy(response, orb->response, sizeof(orb->response));
-- 
2.54.0
