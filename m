Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475383;
	b=gWaUEyp0cUGZ5erX11hFpUKfDQ7vryioGSEhfS3R+3JtQcenN33w5cWCSw6M95QbqVq6
	 RhAPi1oJCOC0GbK3aY7vPArFLslJ+qr2bNnY4iYe9qLbgsv1jWpYmlvR+ippGPZH/onBa
	 sxelr0cKa56NDIquS4EH1IAlO0ivcH4NhONU31rF5lq6QuGwAWqTNzaXc4NZQrt4dbyRK
	 6RxLNCWR5o/2l412hfRXHktbfdWb1o6Gvr7RH+4jZDnw2GF4J/9EXYpo7d38NdiNVvx4U
	 psDbuj8JYk8NYpw4CAU++SOH57/mW+mDsffGFSoEsiyLsIB1K8LzBYy/BZGNtLv/5VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475383;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Llfug1h6uG2i2ReBN5w4s3nrxNeJFK+p7KPK9ip7IYA=;
	b=NmjwzIXToOhZgj2YD67CZaE+BrB3ebPuRTHtMwszUIH8zD6d4DuWLE6ZCUSNwLurcWjg
	 NqPtfReSioLxZMn0Zft0kA7rXa/mheqmlSeb2svrk0YFPHsB3WQZCeCMjWeOp7nIZhm1C
	 Fm6u10ZVIst63zCTl3tkTRDAF2cgRd6agRB51MQdrCjdVc4SzHY5DBg+qoplURzznVOP0
	 6lMGCEq3xYR6HsKBocomKM+Xddghtq62fOxUbmFSpheMzFlrgtKXpbRxz8B9BLbhWqzpa
	 VqXEtlUv1exWT4xJCbDGN/PQmt4jhW1N1JFSFB6kqiQs2V4y2lWkcRyvbdtOhHmew6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PfJawG3i;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E471A606A31F;
	Mon, 28 Dec 2026 16:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E471A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PfJawG3i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ll
	fug1h6uG2i2ReBN5w4s3nrxNeJFK+p7KPK9ip7IYA=; b=PfJawG3ioop/by4zMQ
	4SJm8aW88HSgtYk82WCWkd/aZYN+kvyaBSNWuK4FtsqAej5u5Hm4bf4IJ4+isCCu
	AolKnVpkS/d4SoI2gRpq4d2yV+BZYbiGSGopVu6xZe2Gc+4l9b4+Z3KQOH+S68pa
	TlQMCdxUiRnxCv8RRDlx9cW5E=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCHsH1sjjJrzBEPOg--.3073S2;
	Tue, 29 Dec 2026 00:29:33 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: andersson@kernel.org
Cc: konradybcio@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 5/8] arm64: dts: qcom: y700: advertise the stock PD sink PDOs
Date: Tue, 29 Dec 2026 00:29:32 +0800
Message-ID: <20261228162932.6750-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-v2-12-dts-cover-20261228@163.com>
References: <river-v2-12-dts-cover-20261228@163.com>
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
X-CM-TRANSID:PygvCgCHsH1sjjJrzBEPOg--.3073S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFWDJr4xAry3Gw1fAF43Jrb_yoW8XFWkpF
	13A397trn7WFyIvr1ag34j9Fs8Aan5tF4jvrZFk34ftw12vr1qqrZayrn0qF17XFZ3Xw40
	vF42vrnF9a1kt37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jUJ5rUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7A0mKmsyjm0QTgAA3J

Use the stock default-sink-caps (5 V/3 A, 9 V/3 A, 12 V/2.25 A) as the
Type-C PD sink PDOs.
Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi b/arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi
index c23831985..b7d84aeb4 100755
--- a/arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi
@@ -908,12 +908,20 @@ PDO_FIXED_DUAL_ROLE |
 					 PDO_FIXED_USB_COMM |
 					 PDO_FIXED_DATA_SWAP)>;
 
+		/*
+		 * Stock qcom,default-sink-caps (board-id 0x2010008, 01.dts):
+		 * 5 V/3 A, 9 V/3 A, 12 V/2.25 A.  Only advertise these with
+		 * qcom_pm8150b_charger.init_hw=1 + stock_policy=1: the policy
+		 * sets USBIN_ADAPTER_ALLOW (0x02/0x04) to the negotiated voltage
+		 * before the PM8150B accepts 9 V/12 V.  Without the policy use
+		 * the 5 V-only subsystems13 image.
+		 */
 		sink-pdos = <PDO_FIXED(5000, 3000,
 					PDO_FIXED_DUAL_ROLE |
 					PDO_FIXED_USB_COMM |
 					PDO_FIXED_DATA_SWAP)
-			     PDO_FIXED(9000, 2000, 0)
-			     PDO_FIXED(12000, 1500, 0)>; /* vendor dtbo:458 has 5V/3A+9V/3A+12V/2.25A but that assumes the SMB1396 pump; no pump here, so conservative: 12V at 1.5A = 18W. PDO entries are cell lists: no commas between them. */
+			     PDO_FIXED(9000, 3000, 0)
+			     PDO_FIXED(12000, 2250, 0)>;
 
 		/*
 		 * DisplayPort Alt Mode declaration (matching qrb5165-rb5.dts).
-- 
2.43.0

