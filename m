Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798472818;
	b=IRrBxOZ1qumtf46SkFv0tIe7/7cNmANvTMaxDmlSKHxjwhltILgU8+FXJPiOY0Tn5sLD
	 X+So6evfWfBTkQ9LnLlNCoCUaGKFtdYRTtUfWex/BGF44v9Z/lnCOdmjFifU6yC2+FHg4
	 PeQyfp9vFaC4l80N6Pp/5epcpJcl+Bkbx4+0wS0rBcdLTqkxMOW+vxUKqqPshHHW4nNC0
	 6v4RSAU/Xn5YCs3SBVWCxsdYeupfrvodD++IrUj9zqEcRQGfZf7xFyYdPMa+rNxeO/KOh
	 2bmYd6AC5hGjaT4xa/HQ9iN7Mfp1FPhL4ZkXkuVCvYrGQQaec4SXcv3uMihC39pLZfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472818;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=toK5+h+J9U4Bj+FBpLyAIN/0eWzSswvM2C/RglJS/9U=;
	b=vl2ltcsy3SWnp1Iu6WNl5KZbgV6IzALkeA5UbniQRJ3TeThqpKTpr9hjsoDUkzY6wegH
	 4qNeiQ6GYvNyFYfMmMGjKaPcMX5/kwOUuisN02pMkH3cy2vcYXHtN5Yb1YeisP1PBiorj
	 vQWGub1XR0SilwFhXJ2FVU8iKPsCWlymywYVVuNXupwcuqMsDbUpCNRo78xCCxjnf5rja
	 1xuIrAXwxFQ5SkVMbGBuHs7hrLSIoyqX+gFXlXJ56fuRzRxKw5TvAzXqz4mObMjjqE4gg
	 4pqjGtC6FLpAHwrsdzEnUkO7t3rIkThJ/wbvs0MPuAbcbnDl2PhDscRPxekcNqfLn/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNDAKWat;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA1E606A697;
	Mon, 28 Dec 2026 15:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNDAKWat
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798472818;
	b=Nw3lHQnV4Rez/ucbiNd/6qHJoc9/89xwJ15K0DKAHpO/7fSAeA3IuD1DG8UGwIsY4LRZ
	 TKTdpgYk+AqSsyZUiFKsnfeJLWTxcUfveARQb918FMqgrqOrPsabuNm4SypKzNI5A26Z3
	 qpS4+slOiybo3Rkw59CtlvU3hsqAiWwp3qYF+qsXOrG77QoDd5eIRQ/HLp6Rm7OHhban9
	 hREOR/EsZIufqINoj9klzakG9OGri6YV7Kbl/UL8WVKaAJllMMjc8X3g38cPeV1dM7xrW
	 nFJn5xJsI9UAg86WV2PyQJSojLVNWpvFhkuKCSY4TDfNTVOKuUYEHCzXFWXupHNbRQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472818;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=toK5+h+J9U4Bj+FBpLyAIN/0eWzSswvM2C/RglJS/9U=;
	b=OinsNelfdH/bx2i49CrMdGfk7iUYWszTlzvb0u9XAsSG6q0fDpTUvWLiYkZyMJHnPoXo
	 G85NL2mMrwAti+SCdqm1dcBgimQioTA0RB6XgUEn/8E90o437O5n/8x6To27e/Phw38R/
	 sJ9RQF4C+jmolW6ysXIqPzV5DwdAejMTmsmwzUBvrHruMRBr8LSAF4sEPzkN9GajVQtFi
	 xA07LGSWw0EFHwVQdITA6BMmVe9fMlrLBsWjT3qUwwCAsiAe+YlcEprcLGncQLC8tDVGn
	 /n7BTJE6ZgbUNMuaYsCor2IAzwzuvpPUdbOV3SEYxTwEYD0JnoT9VS7PFOEKQ+ssO/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EEA741F000E4;
	Mon, 28 Dec 2026 15:46:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798472818;
	bh=toK5+h+J9U4Bj+FBpLyAIN/0eWzSswvM2C/RglJS/9U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VNDAKWatZVVgH9JPNqewpAh5QiS5rG4DwSPPXEA9+ZbE77ct9ko0IeQh/2Ae/G8Xa
	 0nSdqmZuwXccLctHSytusPjkthlT21wcH1gMHFOUqi5Voqh2dMGyHj/ChSPphMw0j9
	 MTZftrAM8IMB/Ln7n+ukpKsfW9iaKPXbfefkHc2blGgRtED6sGICZfbkzDV0cMfI+w
	 jiRp+Qbib6yCU6w+0VhHqwWoRh0RfkynDjhvoEOVJFSRS57lUd0o5euaTtKuuPFUVk
	 O3XJDOezgl8kM6Q/Cf/JtnV9jjf726ECQIGKnfyZUGELoxzZ0hh6NwFpDY+z94tV5m
	 At51bGGJ7LOnw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7D168583B5;
	Mon, 28 Dec 2026 15:46:57 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 09:46:58 -0600
Subject: [PATCH net 3/4] net: ipa: Make room for a full INDICATION_REGISTER
 request
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-ipa-four-fixes-v1-3-644f89377e7d@gmail.com>
References: <20261228-ipa-four-fixes-v1-0-644f89377e7d@gmail.com>
In-Reply-To: <20261228-ipa-four-fixes-v1-0-644f89377e7d@gmail.com>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798472816; l=1739;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=WwlCOuS0ExXAptub9FUN/V8iHPnyDrYgc965PcsSGGY=;
 b=dBRdBrcxjIfjN+FT4nP74equSXQGNwa3SyBDI80jlOxjIFLQWQVqQs8lLZvWVKW06W6LVyQ/W
 QZTvnlFC5stBB4xHptewIqwYzlkjj92llC0vJbPPs8AttJEiD8A95BD
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

An INDICATION_REGISTER request takes up to 20 bytes since two more
optional fields were added to its description, up from 12. The maximum
size of a message the QMI server receives was left at 8.

qmi_handle_init() makes its receive buffer at least as large as a QRTR
control packet, which is 20 bytes, and the 7 byte QMI header has to fit
as well. That leaves 13 bytes, enough for three of the five optional
fields. A request with more of them is cut off, and as qmi_decode() does
not check that a whole field header is left before it reads one, it can
read a few bytes past the end of the buffer.

The impact is small: it takes a modem that sends more than three of the
fields, and none is known to do so.

Set the maximum to the size of the largest request, as the comment above
it says. This only makes room for valid requests. It does not make
qmi_decode() safe against malformed messages.

Found by reading the code.

Fixes: 6ec7a9c2e8be ("net: ipa: extend the INDICATION_REGISTER request")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/ipa/ipa_qmi_msg.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ipa/ipa_qmi_msg.h b/drivers/net/ipa/ipa_qmi_msg.h
index 1924ac2df..d0fc73e3b 100644
--- a/drivers/net/ipa/ipa_qmi_msg.h
+++ b/drivers/net/ipa/ipa_qmi_msg.h
@@ -34,7 +34,7 @@
 #define IPA_QMI_DRIVER_INIT_COMPLETE_RSP_SZ	7	/* <- server handle */
 
 /* Maximum size of messages we expect the AP to receive (max of above) */
-#define IPA_QMI_SERVER_MAX_RCV_SZ		8
+#define IPA_QMI_SERVER_MAX_RCV_SZ		20
 #define IPA_QMI_CLIENT_MAX_RCV_SZ		25
 
 /* Request message for the IPA_QMI_INDICATION_REGISTER request */

-- 
2.43.0


