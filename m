Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170831;
	b=ebUY2FtJIJepeX1jmqBs0XsEjwNlTKD/iCp4tKhpABZMUbv9wUkBC7J8v68+dwln2nYO
	 oJc0LFLpBQsx1/fDmPoc+wNF6hKKc/hLweZwCXaEUoMUauOWyVe3aITNJ/Kt2XVXII6If
	 LXwLzpYrxeSMQPNifG3cOaMsr6+TiQLrr1HHws1t+OoyEIhGVux1Z00YQRSYGrvOQ6YW8
	 VwA+A6ZUUOybZo2itOJ16gWBf5XZ7GXESvuDTrYMi2//H0ev6wbIIzngGv5hDEbbZmbRD
	 6kTct8Cktl/ccFbaRmRqhbrwQ7fYJAPF+DTIeSBeqzDTHEKosFbi8PRRhsY8A3HHQPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170831;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=U2DHaR1Bft2j8YQXS9R5GCdWvjytAEndkCkA0rogmno=;
	b=SFdq0b4d9+jTDXdWePTZa+gufzpPsz88a+B5PQ+AspGvqFTp3NEcifdPdZXxoYED8nBG
	 eFjDu7aPYMuOd+WMYtuRnWy8CTjWaIGjzATDv0PnpTeYdcfrvNms0QJEJr9UF6GYXGWOm
	 OsWifAyq1nvy3UBcJvzGpp5EtOERRqNO3WYkVhpDBTOpOTHPj6l5r/ZwKKMwNEIj/08eL
	 ckjbLu5Gg6TPGHs9ILkGzoF5jJ/eZkctOhxm30RY0365fisidhh8rSkRAjcuuXc3MZTiO
	 Gx3gGjGGyatRdXEGRNV4Ls/gQFKj0hCLUmKNcnkjWnRCqtRN/jR1mXI8SfkmUrvpwTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GWFPZ9nG;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674E6606A31D;
	Sun, 13 Dec 2026 14:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 674E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GWFPZ9nG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=U2
	DHaR1Bft2j8YQXS9R5GCdWvjytAEndkCkA0rogmno=; b=GWFPZ9nGttYlAEcsHh
	BEjq7KGBC49sz8Y67RL8pFPtBKgi3FRK1t3RVlJKjcQEFjxRJpRIQoSO5YxV4R0b
	G7iyobjxK0caOAc5rX8/fTzH8mgqYQgFwOt7ULvLsEKo7fnOghV0AkC1V27fRxg8
	H7fFZ5RhXjG3MUC7py2CqmorE=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3__GFph5rKr4tPg--.46747S2;
	Sun, 13 Dec 2026 22:07:02 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH] arm64: dts: qcom: sm8550: fix the swr2 port configuration
Date: Sun, 13 Dec 2026 22:07:00 +0800
Message-ID: <20261213140700.11366-1-zy349931@163.com>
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
X-CM-TRANSID:_____wD3__GFph5rKr4tPg--.46747S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KrWrWw1rJr1ktrWfWFW3Jrb_yoW5Jryfp3
	W3Gay7Wr4IkF1YqFs8Xwn5tr409390ka1DuF1ktFyUXw1UXw1jvr10yFn7Ja4DWF47Aa4Y
	gFZ8ZrW8u3srAaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pR9IDrUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6gYtMmsepoaGGQAA35

The TX SoundWire controller at 6d30000 reports one output port, but the
DT says zero.  The driver then logs a dout-ports mismatch and configures
the ports from a table that is off by one.  Set the output port count to
one and prepend the matching entry to each port property, following the
sm8650 fix (commit c0bec4b58b8e
("arm64: dts: qcom: sm8650: fix soundwire ports properties")).

Tested on the Xiaomi Pad 6S Pro (sm8550): the mismatch message is gone
and playback and capture still work.

This change was developed with AI assistance: the analysis, initial patch
text and the device testing were done with an AI coding assistant, and the
submitter reviewed the result and takes responsibility for it.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 arch/arm64/boot/dts/qcom/sm8550.dtsi | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/qcom/sm8550.dtsi
index 03f6d40ed..8d3a10de2 100644
--- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
@@ -3450,16 +3450,17 @@ swr2: soundwire@6d30000 {
 			pinctrl-names = "default";
 
 			qcom,din-ports = <4>;
-			qcom,dout-ports = <0>;
-			qcom,ports-sinterval-low =	/bits/ 8 <0x01 0x01 0x03 0x03>;
-			qcom,ports-offset1 =		/bits/ 8 <0x00 0x00 0x01 0x01>;
-			qcom,ports-offset2 =		/bits/ 8 <0x00 0x00 0x00 0x00>;
-			qcom,ports-hstart =		/bits/ 8 <0xff 0xff 0xff 0xff>;
-			qcom,ports-hstop =		/bits/ 8 <0xff 0xff 0xff 0xff>;
-			qcom,ports-word-length =	/bits/ 8 <0xff 0xff 0xff 0xff>;
-			qcom,ports-block-pack-mode =	/bits/ 8 <0xff 0xff 0xff 0xff>;
-			qcom,ports-block-group-count =	/bits/ 8 <0xff 0xff 0xff 0xff>;
-			qcom,ports-lane-control =	/bits/ 8 <0x01 0x02 0x00 0x00>;
+			qcom,dout-ports = <1>;
+
+			qcom,ports-sinterval-low =	/bits/ 8 <0x00 0x01 0x01 0x03 0x03>;
+			qcom,ports-offset1 =		/bits/ 8 <0x00 0x00 0x00 0x01 0x01>;
+			qcom,ports-offset2 =		/bits/ 8 <0x00 0x00 0x00 0x00 0x00>;
+			qcom,ports-hstart =		/bits/ 8 <0xff 0xff 0xff 0xff 0xff>;
+			qcom,ports-hstop =		/bits/ 8 <0xff 0xff 0xff 0xff 0xff>;
+			qcom,ports-word-length =	/bits/ 8 <0xff 0xff 0xff 0xff 0xff>;
+			qcom,ports-block-pack-mode =	/bits/ 8 <0xff 0xff 0xff 0xff 0xff>;
+			qcom,ports-block-group-count =	/bits/ 8 <0xff 0xff 0xff 0xff 0xff>;
+			qcom,ports-lane-control =	/bits/ 8 <0xff 0x01 0x02 0x00 0x00>;
 
 			#address-cells = <2>;
 			#size-cells = <0>;
-- 
2.56.1

