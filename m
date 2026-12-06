Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579361;
	b=lwNlBYrq7GVIFAEiYokNHy6fccm6k9XdblDFKvZQchZNDuJT1SQydV/mFFpUpu0Fpps8
	 0sjEz02ESF1S24fHUkDtIG8yhLgeD5uvPvXbTeunEKotaZpKTBJnyioF0F9mVkD1k9v7f
	 17ZzPsX0FCEywLcPnmV1ssd2jLDrsaxYr549BPNMRnBEZOjxJHNNtQSE2+aICpJifjwec
	 ecOXJ4eBx+aHYdgKApWV31NRRQGM9YXk10en9CWbHABYSse77dXEIPe5hZaRz44PBrHol
	 fBPaZkZ+A61VgS+7ztLUbi3EFwM2reJo0EWEOcNA/jz6mY5FY+AHKXBqF6mqi9If/9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=maOQKX7cwZBzVLyDKiNe26ncf7r1fGeJn7U+izAi6j4=;
	b=ysdY2Fvd0L/woJxv94VNsr5WFwQXr3sfbrA9YwRJUFywvHm3atJIKMumY52/U4pXGZjY
	 n00Iw1g87kmVJy9BC23StnaIbE/MNpOSq449dlr4ck3unk9Z4lh/wmqAFhZPSD/DeiY0Y
	 sQBUU8SEGgD0Rzpc/wJ9soz5BupQeWOs3Trm5Z2pn1LoMaG6K3HUP+cwJvsI/9egRmb3p
	 Y+mf4J8r9ZqROQmSQm6b6zfVGhtmoYD7BgJZyB69LeiG74/lTpyc7DONHYYjifRNStWM6
	 gTceE7DTNwUmlDzPY/0sDktgy34m04+85fCT2FgGFJuiSSCbR8NRsnEqAiWB7J4riuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qx8ciPzE;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958C9606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 958C9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qx8ciPzE
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cded697ba49so1016824a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796579360; x=1797184160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=maOQKX7cwZBzVLyDKiNe26ncf7r1fGeJn7U+izAi6j4=;
        b=qx8ciPzEHTrg3sQCaxZAa8ICJZREHRGxdH08i6jQ1YaEqGzIjN93M6WKU1YUllTfIL
         5znLCuMLvIgZ/vTYyfxsYI2KsHbU1ShFp2PZcT/Ac5mXi59OYWauFleiqXfjeT1U21xu
         Jlnj4wfTqHrIHEAglJyAjRbQaPqluQWsahF5GWSiQqKb09LlRf4s3hD/Bt1JS1jQA8e/
         Ypt7dhV6S2BmtACU46BWoZWOs8k/IbOCD5Qy95r+JFVvdEe3zuaKtmPKYxTGJAYMt4bc
         qc3Kqmxp0XWf8CnXT5eru5UlAUk3A78VtIkyVSVyR9u5pqzTRugpArh0e7abrmVyomd7
         0U4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796579360; x=1797184160;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=maOQKX7cwZBzVLyDKiNe26ncf7r1fGeJn7U+izAi6j4=;
        b=nBIEkz+Ow6BeoAKleUQA1o5IWbSL9AKR/At42J6eH0N/RvMtr5aRJxmooRv1L0xgs+
         XV+T1VuAcFvKDTcLrLeCZ+X3YC2mZBgCVElit95oRmrDGktpGOep2QC6KAd23Qc2LugK
         tKvgYu6gskOCx+28mPWFd4OVuc19zNoZhPRAjZMmAATktzfqh/jIzykQ2NkMdt9TtUJp
         4FmevWCtLDdycd9C6CMiBqpSC9+9oItTz8vjHIgnKTibx5dVSSkFCIJH069sAPOQ2ibv
         Yp0+1g9fVvTy20S16NHJ+5O7yKBdO9HezMCYTQ1zkkEpab2eRqohRUhz5UJbr0ltLY3F
         tbTA==
X-Gm-Message-State: APuU4Z9FtU4+x4C/9+D4d8kn52sNQygqp3W56uTzuousi31sBebChEOV
	zr9ExfGJjqXw02sRXFHZgR8wR+Hk3e1r5y9W0mPO+uDoa9CrNqMDE58F
X-Gm-Gg: AZFdTZcVg+8s6sgne0uRNL531pOMXdXYZn/J//n2k9leRg+1K93QYztmFueBYWndxdS
	7Srt9lR6UoglxqT/5+hGjzOSmtOa8AlIbXESGHjDFXXm4wbqLttLLM5/IR8/oKq0Ylg8mFWPR6Q
	1KFwxA7Xnd+N85iP3JGEiCNaKJZAemADcOfZagA4M8unFwJHAC6FIZiooxQ76rO37cSQ5K17Ve4
	igGEeHxfeQRtEsDw63DT8reDt2AYT/BylR8E8BkKEJWg27rvs/f5owXHd2BjIvSwvkNlazk+wUg
	LtwXSPR6DJlptG0XU92tlp1oxs/Q2W68FybKYSwKYCkK570uemW2PKnAvfRCjtD0EngIhqEO027
	P5v1atCgwXso6M+MI4fRFrRDyLGfH12BRwNv7tHDmVhZT7VNsvYtk+9/yPAc/HF3mxoCp7Gzo45
	1bx3c4DOPqV2vHWTCIuWDSUDYLaxReUN/tTkunhLBLLBHfNPIcewHc+Udpl3ONpEvPcvi2+GxdU
	B/wrtMIT+3JwcWoeUKjR45N3STTN5dCfTVwmnQ9uUeHrgc0dTgfiU9B7JWBxgejjv/QUFaHxAus
	hlG3N8NT45UEEpKP6COurQ/foD7Qrwu+oJwGAkYwlztgUTBIwb4mLbJyGGfsqJ/t7/3i4xLwZfg
	KK8DS2uKhLz9AO4Zls5UwSNzdmsqc
X-Received: by 2002:a05:6a20:a124:b0:400:b04a:1798 with SMTP id adf61e73a8af0-4156281dd2amr9222815637.64.1796579359838;
        Sun, 06 Dec 2026 09:49:19 -0800 (PST)
Received: from prodesk.jp.hucpa.eu ([2001:f70:ac0:df0::454])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce14ac081c7sm535461a12.29.2026.12.06.09.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 09:49:18 -0800 (PST)
From: Tomasz Figa <tomasz.figa@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH] net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
Date: Mon,  7 Dec 2026 02:48:41 +0900
Message-ID: <20261206174843.34371-1-tomasz.figa@gmail.com>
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

QCA8K_REG_EEE_CTRL_LPI_EN() is used as a bitmask in qca8k_set_mac_eee(),
but was defined as a bit shift index instead of BIT(). Wrap it in BIT()
so LPI enable bits are set and cleared properly per port.

While at it, move out the fixed offset of 2 bits, making _i alone
wrapped in parentheses to address a checkpatch warning.

Verified on a Netgear R7800 device with the QCA8337 switch on a port
with an EEE-enabled peer that with the fix, after enabling EEE via
ethtool, the MDIO_STAT1 register indicates the MAC requests TX LPI
correctly.

Signed-off-by: Tomasz Figa <tomasz.figa@gmail.com>
---
 drivers/net/dsa/qca/qca8k.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/dsa/qca/qca8k.h b/drivers/net/dsa/qca/qca8k.h
index 956338893032..c33871f63cb2 100644
--- a/drivers/net/dsa/qca/qca8k.h
+++ b/drivers/net/dsa/qca/qca8k.h
@@ -174,7 +174,7 @@
 
 /* EEE control registers */
 #define QCA8K_REG_EEE_CTRL				0x100
-#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)			((_i + 1) * 2)
+#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)			BIT(2 + (_i) * 2)
 
 /* TRUNK_HASH_EN registers */
 #define QCA8K_TRUNK_HASH_EN_CTRL			0x270
-- 
2.56.1

