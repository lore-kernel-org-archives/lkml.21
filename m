Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.71.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267906;
	b=30Ko/bO1E24Iij3EvNkHzJR/vUgEoQLOuirEeFibXMHUibKskUFF0KzcH1bTZplLhuWY
	 JSTgwdW2qvVic6cjc0xtMpDHhkFh689/VJOGmtbqstPIbiQL4TmFbFen0kl7mDF80hHjF
	 3Wq7l1LXzzuA3v37rvC3b6U/1sY6hi1c62simIjE/5OTAKJ2l1oCal1t08o3Iy3XS97tB
	 8ZoaQO2cZVJvZKAPMOMR5IppnOpeyaGPTT9DmXaYcEusN9Zj5VfXSQ001F3UFiYIT3Y1Z
	 9dbvKAuH+oD9+beO23LVjwaUppgJProhoUzfioqinuf1yqkX/hoj9HmJ3YwPAl+0Xjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267906;
	h=DMARC-Filter:Received:X-SECURESERVER-ACCT:x-originating-ip:
	 X-CMAE-Analysis:Received:DKIM-Signature:Received-SPF:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=s/tpx3UILfK/FDz8w+g8b6/xso61Hy13LzDh93dOUL0=;
	b=jM1VRku676QRd8pw219uz4nQnJcAMCtlSqYKoy7ikKhXuL7KiPv8Oc7XbJuuy7AOt8ao
	 XVw+WhFNCsBMLol9Gi5Fz1qX4w1mrv/YotqT3d2swjkybcECpVa/UlIRMEFzPRq4mEEeW
	 LVeYdunXgmSC0hxDU3Wm6+SreJuer01IgrTeU4T44k/JHGofvhCH/ULOy8IBJF6rmj6rP
	 MRoFs47jGqD0Ug/fYoiOYpRrFDzv5IsVMlxscOs68Qm5AbDtFmFx1ZnD3yzpltHpqjKiw
	 WzVkGwAs8G1mLQh6U6nO5lrq3N/LQvdMysAoiogHjLkEK7f73hNwZAx6ZxeIMyZz45Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mowerk.net;
	spf=none smtp.mailfrom=mowerk.net;
	arc=none smtp.remote-ip=92.204.71.243
Received: from sxb1nlsmtp02-04.prod.sxb1.secureserver.net (sxb1nlsmtp02-04.prod.sxb1.secureserver.net [92.204.71.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D368606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D368606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mowerk.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mowerk.net
Received: from 64.189.205.92.host.secureserver.net ([92.205.189.64])
	by : HOSTING RELAY : with ESMTPS
	id d9SuxpeOXJO5bd9Sux99nY; Mon, 14 Dec 2026 17:03:57 +0000
X-SECURESERVER-ACCT: 92.205.189.64
X-CMAE-Analysis: v=2.4 cv=fKOsTpae c=1 sm=1 tr=0 ts=6b20217d
 a=CBZFPsu8XN3xZqRUUnmjPA==:117 a=CBZFPsu8XN3xZqRUUnmjPA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=hmkcLg2-ik4A:10
 a=VwQbUJbxAAAA:8 a=-38Avk4fAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=-U3b7nvNy9ar18kMRFwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=qEJGOrSQMkVTVZfT2C9t:22
Received: from mo-e15-eos.fritz.box (p54b43e1f.dip0.t-ipconnect.de [84.180.62.31])
	by 64.189.205.92.host.secureserver.net (Postfix) with ESMTPSA id EE4B421A0;
	Mon, 14 Dec 2026 17:03:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mowerk.net;
	s=default; t=1797267836;
	bh=s/tpx3UILfK/FDz8w+g8b6/xso61Hy13LzDh93dOUL0=; h=From:To:Subject;
	b=Yf8Bd9s4/cT9wcIz284Tqb8BA0qMYnzcZZboZ4GoE+bLoEutPeZ+bcMY1uia4+tU+
	 38gKBFv/KjQHuDiA7spEGj7P+oJZ5hMstkKL26o40M9FIq2KJkKTBiJqxUSCsgFdYV
	 RFJHYkwfi8tecLyG2+pHQaoGNsvppu9A+HDPvL7y9uoKVWmoBc+AKaqDgzeWZ7ARiH
	 +HmImLtlxcpxFA6GlMGQxJRKLua+bPO8wtl+pXOvKJ4plPTu/ObxSRYjl63mXaH0VQ
	 i1LzBdvDk3cyZ3d+SCxiSrv8bKuQJzqBDjnO6W55Fs3QLpqKOQwCs0Rc0L4t78Meof
	 ifOvBfJ2wbVqw==
Authentication-Results: 64.189.205.92.host.secureserver.net;
	spf=pass (sender IP is 84.180.62.31) smtp.mailfrom=mo@mowerk.net smtp.helo=mo-e15-eos.fritz.box
Received-SPF: pass (64.189.205.92.host.secureserver.net: connection is authenticated)
From: =?UTF-8?q?Timo=20K=C3=B6nnecke?= <mo@mowerk.net>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
	Majid Hajiheidari <majidhhdri@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Timo=20K=C3=B6nnecke?= <mo@mowerk.net>
Subject: [PATCH v2] Bluetooth: hci_qca: WCN3950: Drop baudrate change vendor event
Date: Mon, 14 Dec 2026 18:03:34 +0100
Message-ID: <20261214170334.2009473-1-mo@mowerk.net>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfD0zzvvHKjhUpSsq0LiHDPF9pt5qzn8FE2OGW9Ok/X7GbrD8NM8LjNJSbn4moOR+Ah7DwfjRzS8BwMY6DVcGDyqGLuoR/0JU8sJnzil/SYOxDJeGtjMj
 p6I9AyHdGdnKsS/U7a9U7Jkj02YI4bOceAdKcBhRHdiCLZzkWlSnmozWUUBgL5zjzsdfu7shCYlSfbvGgnFOg2QSF/wqaPGHiRgusmEdbsTOpunN4x9QpUll
 D/18YX+rcLYuX1kTnlM35o05e+Bg0hFEz/8nu0zYnEVbDScq0PQTYx6hO7kBlkUc9tEvS8raLbGr+UCpaL5KiK/7LOd7Z7BSyLH3F7RgxQfxzsBlwxD6SQMZ
 0FcTMP3aBxY59J4+JIHwQ4um69aiG9MAcqoIncHOp37XQmtzX2C9pJ2LoRQReNJa0TRfOUrRWtI+gH3Yi/kmXyMT8dmcxynyQHqhZSc4xtZ4RE/ovyorlWN0
 bM9Z/Nkos/iNf6XL1Y92k7+EpOQgIeZUL5sp+g==

The WCN3950 sends the vendor event for the baudrate change late, and it
is taken as the answer to the last firmware segment:

  Bluetooth: hci0: QCA TLV response size mismatch

Drop it in qca_recv_event() and wait for it in qca_set_speed() on the
WCN3950, as already done for WCN3990, WCN6750, WCN6855 and WCN7850.

The problem was found and the fix written with an AI coding assistant
(Claude).

Fixes: d5712c511cb3 ("Bluetooth: qca: add WCN3950 support")
Tested-by: Majid Hajiheidari <majidhhdri@gmail.com> # sm6125-xiaomi-laurel-sprout
Signed-off-by: Timo Könnecke <mo@mowerk.net>
---

Notes:
    Changes in v2:
    - Add the missing "---" separator; in v1 the notes below it ended up in
      the commit message.
    - Shorter commit message, the tool use as one sentence instead of the
      disclosure lines.
    - Add Majid's Tested-by.
    - Link to v1: https://lore.kernel.org/all/20261212220803.571116-1-mo@mowerk.net/
    
    Tested on a F(x)tec Pro1-X (SM6115, WCN3950), 7.4-rc5 based: 20 of 20
    Bluetooth power-ons, each with a firmware download at 3.2 Mbaud, no
    baudrate timeout and no failed download. The tests were run by the
    assistant on my device; I read the change and the results back.
    Compile-tested on bluetooth-next.
    
    Shuai Zhang posted the same change for the WCN3988, the two patches
    touch neighbouring lines:
    https://lore.kernel.org/all/20261104095026.3414666-1-shuai.zhang@oss.qualcomm.com/

 drivers/bluetooth/hci_qca.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index f695fe3c70e7..7b4a5ac4f473 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -1531,6 +1531,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		}
 
 		switch (soc_type) {
+		case QCA_WCN3950:
 		case QCA_WCN3990:
 		case QCA_WCN6750:
 		case QCA_WCN6855:
@@ -1570,6 +1571,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		}
 
 		switch (soc_type) {
+		case QCA_WCN3950:
 		case QCA_WCN3990:
 		case QCA_WCN6750:
 		case QCA_WCN6855:

base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845
-- 
2.56.1

