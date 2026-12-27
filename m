Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346795;
	b=j7sFgV1xHUmDos0iiKT4EDdKnut6bxOsSXnFj96rgDzVNdL+M479VjaxLTmCkqFYCIr+
	 Bh6lqpxuOV5LQ4OJ4Qa0bceV0+Kw2Vtnm5koXccFlVsZ31iwH1ooikt4BfYrG3Gq13akV
	 XDlw+gwqO3s8CLvVjI7OMje8aBrdCxjKVzhEHHPoGgEeWlcIhs6c3SDfDG00emw1q0vSr
	 g8LZFB09JPxguTwMc/5UXttK/9kJqI7V8palu5Aaw3n5MC0rXQ7x2nfdyELbIdtxe63N9
	 j3bdoJjn6/vLAr8VugcI4gDp79N749oItPSWlURFBCMi4VlyAV2gZcNQLfmO8nA66WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e4t3nmFLAvqKqh1s1D1CqciaHl86i1LZrz2i0Vx0Xnk=;
	b=uuVYdCe5ko5TQ69eMjovrKcJmJ30xcpL30zAF5ekxcdfOlKh2IXBSuSmRSAUmJWPXf5A
	 TN2XiAL5U/83ITYvVb+CcAMyNg5cXJ0qZnZJMjKxu1NprM9rRAanXQ/zxZ1dqddU70AGV
	 tP+THe6QyNLTGerhbkirN6hzA1uOdbr3FVbE6wVDxUh1bQJgNQJ/FZilcAVwWj3365HFY
	 n1G1FgkNIHuMwIjF8K/iAr0H01jROA8a1nmE9V7RRQ6V5uV56RyB5gr3u3iIHAAuCEpxg
	 cTSmSAB9mIhdcktzierKSaaNPbDInluYJT+0pXadGpWn3KE13Os/eH2GxdlNQUIbYvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdPdJOr0;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A7C606A6B2
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A7C606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdPdJOr0
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so2117424f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346793; x=1798951593; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4t3nmFLAvqKqh1s1D1CqciaHl86i1LZrz2i0Vx0Xnk=;
        b=hdPdJOr0ah/vTyNFUHSxPpC/kfNVVsWXeuumpcJJAF7CdqWr5adMqSW+gjjMBjzrXl
         3moJB+pW4s4gel4lxwG76nlOJUuNMLb4ZF1vYBrVD4enSGOYtWddGgpuqI64bFAcn/C2
         ++v4liPfa3a8/j/2T94pBvWb/NNimRBD5LTMGX2FQgOt4SKLy+evMtlxeFXq+AriuVbr
         pvmGo0EinMdwzPaXYisjuwPpYxa7u0tVMInl7K19B7oyJAoScS3MZao9qvEKs4RMtA97
         duSrsx/EVX+mc4iftTit2Sqdt8N/mnTIgWD96sGZ4wcZKQ0CwibnVo6uJqHT15DwyTGU
         HaWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346793; x=1798951593;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4t3nmFLAvqKqh1s1D1CqciaHl86i1LZrz2i0Vx0Xnk=;
        b=GWgLZzcmyfAeO4b+GOXF4Slgh041mtg2XCX3GbVkGTdA1R/0I1oByEJXq2IaGnzUhM
         FYTB0Xu5V3UAlxnaoKfz66bC52xOxqSgGjrTCKHw4NnkSn9pl0uwqhDXA0pBhQ8om1vh
         qbKsZnlfOtsFQOZAXwH9JmhU+gWuxEu3yC3j6GMNfkp0qofXVl+RUb1JBdDMzY1ORbui
         3tWDNEaMaofIMHuEQNavbgVz3kmF38UGXYXucLIPegh5WcbM+oVpYfjqohynwL1XuhFD
         Qt8HYAx51iha9saWA5BTfpbs1aEWJcjWuWKuLouyKlWCrKqadJlux7xxTa8Mb/JEZjsn
         VP2g==
X-Forwarded-Encrypted: i=1; AL+hErGDoxKo4Vxs4glubc6jvn2shYAqTjE4SIXs2c+kZAuXGOP5a3H7KOdA6UGaNI+zvaSG5JouefSuENiofx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQLju6x9jhKgnpWbR9wvmaJXN8gFiDx2OEGI2ks+CR/d2trv+v
	ARsFX8Db71Jfx9ilA3jB3j09VxoZfRgt9rX/OApRWTVmfdZXUDkO02Cs
X-Gm-Gg: AZFdTZcRLvElDv7jdJZOcPhHq3IQHOUxRoXKzic2+WhAPI6w5gsKZ436t8Xwi58gg8n
	LwA+1CibfkD1yc2Lbjn/5XiLBSkcjdYoD1earWEBjv/3l4eYxufv1V0ODvrY9Cf4bu6SXwrd7Tc
	RDsyCzYFMQprZM9eXYU8LTnDQu3RLLYTAKX90tbFHGPMmWQbzS6uk/rlWpg/ums7K03F6tC4NN3
	t5Xk281NEC9IebuDrvmgxBEVM0cKn+LB8EEEuopn4JnFQ1mK9muxtktGsGx3JhtxE+ASp3pPvMi
	nPhLV0qa4GIeeEj/A9olc/AtC6xeWR2aO0c+/VKP4zk+LIkvj5aL+eA0v5eyyX+hCbyGDWbqGzU
	j8bD14UKhNBZw2NS1yd20KqMLMpnMq5Mta4WPoup13qhjxTp8qjcE2d0kgjYNj2EFqTTFVlXu77
	kl3f4nYW070jDS5AKWi3qnQ5aHEYRQkeXYWJGPZypUNZE2QzUn+cHHlrAVcqc8jrlDrAZmmKFNJ
	V7HSuqzExLTMgeEoUL4BNfS9E0l2LZ4SKWFsbqqqoV7GHlb/zs0iY7RklfHPZo+RU+3gTk2mPv9
	1MpgQvE24G7gGabEncpDhiIUGuXhUWXMZhnZU5YCW01plyzfiZieVdgnAnaugjoukB+/iNqFIv0
	RZEvInUmFxK3m7x0RoP67+IoihfmgyarYFdMjb/d1A1ooJ0V3Nd7YDdd0ge6q14YLig==
X-Received: by 2002:a05:6000:40de:b0:4ef:c287:d032 with SMTP id ffacd0b85a97d-4effe7bd73cmr24925927f8f.28.1798346792698;
        Sat, 26 Dec 2026 20:46:32 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52219680f8f.9.2026.12.26.20.46.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:46:32 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v9 6/7] arm64: dts: qcom: sm8250: add usb-role-switch to usb_1_dwc3
Date: Sun, 27 Dec 2026 05:46:22 +0100
Message-Id: <20261227044623.20952-7-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227044623.20952-1-rofikcoga@gmail.com>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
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

Move usb-role-switch to the SM8250 SoC devicetree, matching newer
Qualcomm SoC dtsi files (such as sm8450.dtsi and sm8550.dtsi) so
boards using the default OTG dr_mode with a Type-C connector do not
need to duplicate it.

All existing SM8250 boards either override dr_mode to a fixed role
("host" or "peripheral") or already specify usb-role-switch, and
dwc3 only uses usb-role-switch when dr_mode is "otg".

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index f975c2183269a..51899cb144516 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4231,6 +4231,7 @@ usb_1_dwc3: usb@a600000 {
 				snps,dis-u2-entry-quirk;
 				phys = <&usb_1_hsphy>, <&usb_1_qmpphy QMP_USB43DP_USB3_PHY>;
 				phy-names = "usb2-phy", "usb3-phy";
+				usb-role-switch;
 
 				ports {
 					#address-cells = <1>;
-- 
2.39.5

