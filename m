Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359758;
	b=L+0Pp4U08fwFtGKyXq608MC6iwQcrAU4DpxDXX6sKgf7ONiVqAUKloJOstWXStzOGz37
	 y12kEmRN6s2ZTSEN52/ysrql6OXhIoe20aPFkq0L34u+5JFJ6BkCFz/jEurREEodia+tl
	 uzQwyEa9zBUBTHTB+eEVH2rZAGnsSK1iqaUB2d7iltTkchYXZVgQUN8LWFxSttMRRO3iX
	 8v1GhAZAQcx5sq2wD0eEONEVCjmprArJ1njm4NvegXCVXrc2UShgHa0UIpCdaxJETXnke
	 0pJU3TxTj2g4LXEkxP0z64c1Bg20YTLKPdO+X67aRevryvrAe/SSy1aBGcmo4WHU1Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=21zQDr3sZOjXITaKISm+6QTFq9Vdk0PXUfHi9nR34ps=;
	b=uhNcQ4UfgBZ+CJBYP1gZCV5KNReIVCKNhYDwl9n+1gEu4RvH6i0V10IThaF0RmrhbvTr
	 X5ocJAM/ZLL5TDPGwWlkDybvxk2S4d7ymXjgHYD0pw3a+oloEiBbnV4Uq3gF9jjlNvNOQ
	 dXtDer816JSGHafgsvIH7zfOEvBFOwIya1suwDkyMe8XIt0CZPlkS/kDNYPFSqJjj/bP/
	 nrz+V77CozVyYBdKZHJOGoxo3uB8WBj0KR/vqyn6S3yCLT1xQST0hJIdAlun5WVzv2DcE
	 Pp2pQQNM+rZ95sFSb7ix6OsRlfUsYOFyxQGTPpseIevZgzMxUVim9DgK8xouyXorpQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzSvmUTO;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9B3606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 08:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D9B3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzSvmUTO
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso1713892a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 00:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798359758; x=1798964558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=21zQDr3sZOjXITaKISm+6QTFq9Vdk0PXUfHi9nR34ps=;
        b=KzSvmUTOFOxodX56CmIEefVDtTNaet9VRspBQG9IgME2PLqdIP9L8LW9lBB2VIoDRZ
         JneQrsYFbh1+Ov7C8tBnQAq6yXeCtwRKZvz+8i1ZgmS/mwG/MJwHOxyCeUGNwaOeatJ4
         IXAO8a0nwctfS590IMOCIWQLGip3s47eg7UARCWlKDw3ny/pPDnUlMLec+fpgZ7VBKjL
         NJRBSKE5/5KPYC3cpS4TiKYnk1Zmmh5TzH7yKxLkA4m4o7WytUrQ+TSrS9V/ND9ctrTg
         9c5F/4CcrSKWETL5OI46X5eH/GPje7OPS9NoxU6/WKTCHa2vo+0YctjYX473VzodPSPm
         jcoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798359758; x=1798964558;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21zQDr3sZOjXITaKISm+6QTFq9Vdk0PXUfHi9nR34ps=;
        b=XSdDiyEc92BRqZslOEEfCqWNfSXMlO1tVKn8BDfaESFZa0tCDXbdWlXZlBCIn9GwVf
         W7pET2OEdBdpX0T9YvxO2vroBtIqCc1SsU4FuJi8YzIK/uXL55zCPBKc1aHIDbj7Fdxm
         zlFtf/U5dp9+JQYC/m6zWzIBM9bDMUb3jrmfLh21j0fBL2bpjfkbYYQ0Q6w2cDRhfyoG
         BPgTrQ/PFEzoG7J6CA0NpHvZ/4f1oIo+aFtPmP03zsPkOlCL4TorLbEYVUOMsR9W/fRa
         3EWmtqdXMgVPQdqEwsEnFjiJ9it1EI7eXLrxIiplLVuxdMSJHDx+xBjVQ4sRZFtuh35a
         riOA==
X-Forwarded-Encrypted: i=1; AL+hErHCA1Vec5bdnmzVa6G/oeLA3bqWnUEnquvRz94eH6y7VayJiTLdPN8I3mjhOicdgN6iRPIurryBC2aOKvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEddTEZublkVMCBSKHIFLRHq5scgz2Jc5ynut10IYUsHN676gyt
	AcoHk4jfxblzAEHCVC9KzPB/w5PnGSYgOV45fe/8wAyvDz2f7UYBgTsp
X-Gm-Gg: AZFdTZc1Jl4mqYqbirn1Or9BkLgARb8aUQvhJ8N8r3HeL7i1v7boh5Ckrq9A2LvrgQV
	RumK6FIiFY4ADa3rc9sEeIdAeAMZ7DC1TPNn51sFdAt9+woZW4yjQSxRaS/xwerdAPrgu6tt0ZW
	0BM3X5TIVAveZzceOTzdSuxtHTNciyTYQDsXc7Lw3JupRzRj3VYU+2luAxPrYC6jTSkuKPkWGY6
	6Uu58wr3B6Wg1adRQJOD2xITnk8sUk8arAcECdZBh3b6rlibHsPClEAlhGrJ1tFgkJfHyUUUSBz
	JUKECOi6Ol6Sir1WHcqKdDOhIX33ouhV9rwThbTf4nc9o0+JK1btOUrN5U4I+7P6Hpz8vXf+vv+
	dO/9SHhHz7Bk4wImL7B5V1/oAn3rahKw6+kz9ZeoWrZp34qQOrjjTvMpytKvN6243dgUoLjGO2U
	K83aKkbTsy4fLl58S5/zG80E1fats1a+XYN+fCTH3uuMePn+9S8gWYdW+CYmA5Dz0xIp2ZfFkWA
	+pkOighwfbaA+8O/LqylQxfn9cTsVaVHvUdK3Rfm6vCRM1gDuMnqmpvduJOrrPKJP6cLonzWTC7
	hs7TSFKZghQEqzto/yVqcdtgOuSdyFSyGXGPKRERq3qQgg==
X-Received: by 2002:a05:6a21:2c17:b0:41e:a0c0:1235 with SMTP id adf61e73a8af0-430dd516f38mr14247708637.49.1798359757532;
        Sun, 27 Dec 2026 00:22:37 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm1668707a12.28.2026.12.27.00.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:22:37 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/2] nfc: nci: validate payload length in core response handlers
Date: Sun, 27 Dec 2026 15:22:28 +0700
Message-Id: <20261227082229.4072512-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

nci_valid_size() only checks that an NCI response packet has at least
1 byte of payload, not that the payload covers the per-opcode response
structure:

- nci_core_reset_rsp_packet() reads the 3-byte struct
  nci_core_reset_rsp whenever skb->len != 1 (e.g. skb->len == 2),
  reading uninitialized memory past the payload.
- nci_core_conn_create_rsp_packet() casts skb->data to the 4-byte
  struct nci_core_conn_create_rsp when status == NCI_STATUS_OK without
  checking skb_headlen(skb) < sizeof(*rsp).

Check skb_headlen(skb) < sizeof(*rsp) before reading the response
fields and complete the pending request with NCI_STATUS_SYNTAX_ERROR
on truncated responses.

Verified with KMSAN over /dev/virtual_nci: a truncated 2-byte
CORE_RESET_RSP triggers BUG: KMSAN: uninit-value before the fix and
fails cleanly with -EPROTO after.

Fixes: 6a2968aaf50c ("NFC: basic NCI protocol implementation")
Fixes: 4aeee6871e8c ("NFC: nci: Add dynamic logical connections support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/nci/rsp.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/nfc/nci/rsp.c b/net/nfc/nci/rsp.c
index 02024c94237f..845d00a3d402 100644
--- a/net/nfc/nci/rsp.c
+++ b/net/nfc/nci/rsp.c
@@ -34,6 +34,10 @@ static void nci_core_reset_rsp_packet(struct nci_dev *ndev,
 
 	/* Handle NCI 1.x ver */
 	if (skb->len != 1) {
+		if (skb_headlen(skb) < sizeof(*rsp)) {
+			nci_req_complete(ndev, NCI_STATUS_SYNTAX_ERROR);
+			return;
+		}
 		if (rsp->status == NCI_STATUS_OK) {
 			ndev->nci_ver = rsp->nci_ver;
 			pr_debug("nci_ver 0x%x, config_status 0x%x\n",
@@ -311,6 +315,10 @@ static void nci_core_conn_create_rsp_packet(struct nci_dev *ndev,
 	pr_debug("status 0x%x\n", status);
 
 	if (status == NCI_STATUS_OK) {
+		if (skb_headlen(skb) < sizeof(*rsp)) {
+			status = NCI_STATUS_SYNTAX_ERROR;
+			goto exit;
+		}
 		rsp = (struct nci_core_conn_create_rsp *)skb->data;
 
 		conn_info = devm_kzalloc_obj(&ndev->nfc_dev->dev, *conn_info);
-- 
2.25.1

