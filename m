Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721430;
	b=2W9t32IKq1VhTDkiX9hcsHwC/Jm+ABbjF7zwP+6V5JuhCTKRkf5IO03PuyIPBelkYtRI
	 XzZO3AApet9slnt1eba/lpn/3Txfh9yTvEODtK+aasENAEfqju+n1hNpTlb+M7V1rZ51R
	 0uSCcNcMWF3DRH80E+Fzni9sz1l6zORftVGt8TPQUrDGA2oBsAIId5lK7M9XDzxxRpSRN
	 w472Bqlyli6lWG6G/dMJLQ/DEEX3chJ5As5OaDl716SN/ZaMMdrR4mDTSKkyRLB1rIkNV
	 5+lJqKomaKiFKNlglrglorJx9cdJwQRacONG4kc/jm0uSvh/oMibzrPSSSLL2XjXDZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NYCO/ZSYri246Qdz8MhRcFqEBsIx3az5Vy/gJUtmLrY=;
	b=vnLoqvWMO8ZS2VhwjHqsUI/OhVHNrLhDrVKzsyNS0HUELZWnFsKEQYt0qco99GElvOMr
	 U1sFYTj+l1jGFhUKMaVCNntWFfDrv2aLjOEDZh15V38mYlPyI1NCTdKsZEaSQzDEBBrVr
	 SY1fwApeyB3Mi0+MSlG5GdKzktXYQEe2t/NaqV4Ln+nT86vHCSBTUriLg0ugnwE0NgFcA
	 T7k6qKKoH5ereAtkj7OQF4vZvCyc2jW3qt9tn1ACVqTAWsaffpiJAB2hq5E0X79lw456D
	 /m0ZO+2ID1PFXJxl6Hhg35rLwPd4dVPb97EtyORysfe98CVJ8XJ24vZOZWCTfd4vqFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NaGGqki9;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C543A606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C543A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NaGGqki9
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so2073643a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721429; x=1797326229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NYCO/ZSYri246Qdz8MhRcFqEBsIx3az5Vy/gJUtmLrY=;
        b=NaGGqki9O7ABM3dD1zGUAMDYnlFG3eN4HtGXSnhPvz9YrWCcBeDfZp8XC7HUgEgV8b
         9yEmUuDn8Ed1y3IYL1XdM9/CoCMaaQHO4SaL6ZVFoIuzG9rIqlSWewFoeLjCMjlubcqn
         ZhlTNscVgetiFvSG/pI3bgkaChu6e8SESrvAiJ6ndyF+sInSL3hvNGFz6j7TI0jEjnnT
         uZF4BSn5WCyQ5gvwcq8HnnE34sFN5rFbsELJXVM7YaM1BchVtxg0Fooui5kvsbghvvas
         AsgLghm+Ly/1fzps9+9UjnQom7RFDsRm68kc/uiLX/yLlcfMhmN7AoJD5MNCs/gXswky
         gFeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721429; x=1797326229;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYCO/ZSYri246Qdz8MhRcFqEBsIx3az5Vy/gJUtmLrY=;
        b=gueHmEOolIVR/UZ7MdKggFa9BE/597ZezOIAGcrA7nZ+1hHXIpv/+Vk8h1tuFPZ9Zf
         wB+DbkpU05I7YO3jvKM8x0uRBZRJjrpYmEy9N0obRZgSOUNryy17NZI2qsOanjOc2r9Y
         wGRid2APsS6UN3FrbuZ+UFwPEVzIST4Ol2tvfVo5AV94QTffkLyK+V2OlbzkecwtbVxn
         R6BBIlKO6zN/45/1j1+nUfvG7oYld6oxC2qGKEHsvDiRWLDWZD6KbUe+65pGWGPQm6x1
         Y2f+gBtOpgIOgJAF0UmRJTqtVTkd36Nvz40Uy91CZjSR5UGu5upzQMp5r4x287eJe8g6
         YY2w==
X-Forwarded-Encrypted: i=1; AL+hErEYQ2QijeU7Tumr6vSkxGj7lGG2AJD5s7ogXZ8QoOqff6HkVmioFpac4dfqp4z4o278cusL1rumQfjmuOA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUS2syKpzdEcVMIV++7ViZWHk2iCjnfm5LF1Brqe4Univ/QDV0
	+gHJzF7rWfgZ7os1JmX7fjEmvUGEU3945u7h4z+4IZ/rDy7SxcxCfqCp
X-Gm-Gg: AZFdTZeajxRNBUT8rz9sV0MfRpF/6rp6ct69ES8OI2ZMD4IauhCULG3zxw53vuSsWbB
	Ueppr+Nj++mjj0wJ6Anriaa2Mm5P6A3N7wf2jhvN2qdy+crdCHZ+UGM/igmzaoCMiKGwvTMMkwB
	la5pHxs8OHnJlVWXoJjeRT3rIhgx+BUgxlehAN6n7wmU2mMHP25wSsfg+tk0rh4/fDKxD/CE6Vd
	0cOZ7H/Jdonn0I3cRA21O/9pCqpMQNzboaApYZawnxSHlPTaoYBIPFfMga3hccPkePjLz3l0Wpe
	opxpf/6eX6MvwPYcek9HsqhEF1YXqG0puETvoY6HaDzmXM9xiMU4AJgKq1wwk2TwIiiQl4eEVVL
	DIIuaWk7QJLpwTO7DGPnC8fGVRV75FCqmu0qYrFuBlOpYsZcdYytmpQyTMEG5NQ/UtCOTPaRIw4
	xF8+TMlhVX9ReT2547ZQjXVI/WnQb+kdfzA6NZKd+F1gdHVpFFw7ayNRByOhMdfJk7xF10hjNut
	NoIfTWPDdKUOwqCZr2dHSZVQore/erT72l3cWQa3IMGksaI37Kj7xHN4IFzV4of2VFaziiWvkfK
	oyoNJXig9QYGjwrHkk5aWF5FuTxPJFO6crgsO9wYXzljGUYN7xW+jal7MT4MFoHX11m3uQ==
X-Received: by 2002:a17:90a:d885:b0:3b4:d6a6:e5b with SMTP id 98e67ed59e1d1-3b5e0622a5cmr10550143a91.33.1796721428966;
        Tue, 08 Dec 2026 01:17:08 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd54d15sm3303726a91.16.2026.12.08.01.17.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 01:17:08 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Johan Hedberg <johan.hedberg@gmail.com>,
	Howard Chung <howardchung@google.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Bluetooth: L2CAP: Fix remote removal of fixed channels
Date: Tue,  8 Dec 2026 17:16:48 +0800
Message-ID: <20261208091648.26753-1-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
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

l2cap_disconnect_req(), l2cap_config_req(), l2cap_config_rsp() and
l2cap_le_credits() look up the channel named by a CID among all
channels of the connection, fixed channels included, and disconnect it
on a Disconnection Request, a failed configuration or a credit
overflow.

Fixed channels are set up with the link, not by a connection request,
and are not automatically set up again after removal. Without the LE
SMP channel, smp_conn_security() can return 1 as if the requested security
level were met: locally initiated channels can proceed without
encryption or authentication, and Pair Device can report success
without pairing. Removing the ATT channel closes its socket, and
removing the BR/EDR SMP channel stops cross-transport key derivation.

Only channels set up by a connection request can be disconnected,
configured or given credits, so treat a CID below
L2CAP_CID_DYN_START as unknown.

Fixes: 3defe01a4839 ("Bluetooth: Add L2CAP Disconnect suppport for LE")
Fixes: fad5fc89594d ("Bluetooth: Add LE flow control discipline")
Fixes: 70db83c4bcdc ("Bluetooth: Add SMP L2CAP channel skeleton")
Fixes: ef8efe4bf8b5 ("Bluetooth: Add skeleton for BR/EDR SMP channel")
Fixes: 96298f640104 ("Bluetooth: L2CAP: handle l2cap config request during open state")
Cc: stable@kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
Tested in QEMU with hci_vhci and an emulated device. The patch blocks
fixed-channel teardown through disconnect, configuration and credits.
The LE tests wait for SMP instead of sending unencrypted data. Dynamic
LE and BR/EDR channel tests are unchanged. W=1 and smatch report
no new diagnostics.

AI assistance was used.

 net/bluetooth/l2cap_core.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index edbfb775a375..4ff9a08230ee 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -4740,6 +4740,11 @@ static inline int l2cap_config_req(struct l2cap_conn *conn,
 
 	BT_DBG("dcid 0x%4.4x flags 0x%2.2x", dcid, flags);
 
+	if (dcid < L2CAP_CID_DYN_START) {
+		cmd_reject_invalid_cid(conn, cmd->ident, dcid, 0);
+		return 0;
+	}
+
 	chan = l2cap_get_chan_by_scid(conn, dcid);
 	if (!chan) {
 		cmd_reject_invalid_cid(conn, cmd->ident, dcid, 0);
@@ -4864,6 +4869,9 @@ static inline int l2cap_config_rsp(struct l2cap_conn *conn,
 	BT_DBG("scid 0x%4.4x flags 0x%2.2x result 0x%2.2x len %d", scid, flags,
 	       result, len);
 
+	if (scid < L2CAP_CID_DYN_START)
+		return 0;
+
 	chan = l2cap_get_chan_by_scid(conn, scid);
 	if (!chan)
 		return 0;
@@ -4980,6 +4988,11 @@ static inline int l2cap_disconnect_req(struct l2cap_conn *conn,
 
 	BT_DBG("scid 0x%4.4x dcid 0x%4.4x", scid, dcid);
 
+	if (dcid < L2CAP_CID_DYN_START || scid < L2CAP_CID_DYN_START) {
+		cmd_reject_invalid_cid(conn, cmd->ident, dcid, scid);
+		return 0;
+	}
+
 	chan = l2cap_get_chan_by_scid(conn, dcid);
 	if (!chan) {
 		cmd_reject_invalid_cid(conn, cmd->ident, dcid, scid);
@@ -5566,6 +5579,9 @@ static inline int l2cap_le_credits(struct l2cap_conn *conn,
 
 	BT_DBG("cid 0x%4.4x credits 0x%4.4x", cid, credits);
 
+	if (cid < L2CAP_CID_DYN_START)
+		return -EBADSLT;
+
 	chan = l2cap_get_chan_by_dcid(conn, cid);
 	if (!chan)
 		return -EBADSLT;

base-commit: 37d36a7c7d904fe7f4151c575ddebe2111a7cad1
-- 
2.56.1

