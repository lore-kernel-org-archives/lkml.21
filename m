Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889545;
	b=Ur5mjWfAs5z4/hkqAQpXlT6VWOXS+uxDVgyfv644zAeLXS6KN4+18LUQ4XRjK3UzNWHn
	 r4fdRxh6ZhlZ5ko6f7JdljlGSdehu7SFH3Kc/r6Hi4pPsWd1lSlsqI20nXX51mKmQVKMj
	 9z/YQXH0nuAwLTP4UfvNXSUGNEQ14CtAWp/qr+23qb5Ean0Puw7X1gLlU1XwS23rXehXp
	 KyKWWzvqaikUtQht8GsgGONlJj+aTGCt++WtG/tOkpw7/GjYtDMQH4LODomkddUuYpc9N
	 M21laQNdol505hwBggvmMX+O2wRHF26dJZDWfVViaoqegPQzyjH9TswoamnOJsCbhKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889545;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wSZNYZQDd/nzcm0SvNvDaQ+vIcmggIRQ03qqolENz+4=;
	b=FjbDlVKWl0Nlr2gAUATC06S3l5q6SibMuBb/E82s7JHDHBYUJf9PowmgRt9IDqJcyQHC
	 1HSL9+79Ot9cWiJfIRcmonnm+wGQleoQ4a3CBvi+Ib+nxQa3yY6+aEydq2F9zpzx3qFip
	 U9Yda9+nXJcj2MJqOyCWOtMfV+8+ykVDTJKWyKp4PRXU4RTDlBxo9aXLmnw+R73f7TqrD
	 LotF+aZfQUFzUNUNIate/e3/CWN9k78IZhfxYNufr0yRXphN0kaueC/47rkQ1hLYTjxDV
	 sny1ynkwaaVrmK8m59vmn4Pl8x1wtPWm+rIC4TxPbeB9wUXn2n/KNZmzsvgsEQyl6+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ywQA6gnj;
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC71606A68C;
	Sat,  2 Jan 2027 11:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC71606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ywQA6gnj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798889536; bh=wSZNYZQDd/nzcm0SvNvDaQ+vIcmggIRQ03qqolENz+4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ywQA6gnjdbICvfKgTy6zUHaGFm6TJVlg8fL8Y7p2C09Eu3ImUa7pYnjUkA2pQdRlI
	 KaHb6vc6+birgdIWwiSuRnay6C2f2xAAEYyXn6RhIX4aNxQpqebQH8ydNoukcebAE4
	 L5GIjSsLWmJhU0Q8AOJHgJ6eFlulFQXO2+Y1JsBE=
Received: from feng-VMware-Virtual-Platform.localdomain ([171.88.96.234])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 80523A75; Sat, 02 Jan 2027 19:32:05 +0800
X-QQ-mid: xmsmtpt1798889527tsj2rv3eu
Message-ID: <tencent_68988B20BDBC1879E56006D36E1ECDBE3C0A@qq.com>
X-QQ-XMAILINFO: M+CCxu5Z1xuSeu+OtCDusd0yo8KATJH3fR1GBnhEVKKpFXVl6/w2HP/AYlq73m
	 rwUSJbSlMrYpFZO/wgTNlT25qenC3LIIaz8RJ4Uk3ClXJ+6dAUwKxv5pHkaoT6AQAvjbbmZbmgjH
	 jGe24u6M9gpH1lfPmkzcAfl/OoctQ9dhVPDFI/Jhi7iH1Knq2OxpAfwu01pWXjreadUZVnjpiDpQ
	 3PXrv5VYXbyhudM5PKVQqvrGYWraPiLWo3MNdy5pu29KpH+WyT8HXGn6Urg53B7sUUXl9LJ49810
	 cMbXdDi6Foh7RTvNWtBEEX89ZeQhGbdQpF1xOCT40mOCkATRSbwWrBFnskecXzixCAQw6bV/knmF
	 DaI6OmM5JNdI41yrShYDs9zu1ttVi4NVWMK09+icdaeEvava3eV872AmmWgA6mtyREUutaDIQVVJ
	 W01rtvYpwRvwjR5DV5f8bFFo+1gD/PHEU6tlGXwu6Kslnm/OJskb+5I8T4P4lH7klg04zXnWhf/i
	 AKrO1Q1WCO9UvelRLx9DDeWYPwhOCO5qZ3zA8MGdyY+8JNJwv9HXujqCiFXJ8zfIsEOCioUtwX+q
	 GmmDTPm7nzOS4VAphlB/kJRDvrc8QHsAvMXmCndNnDxM6sDapZq3i4tDJ2+73yk4AKhdwy9Jr2DQ
	 B06ElAYSoBPR+YlB6myo50F46y+RIpkBul8pjYEKno686geSLXyeyw0JfwGnvehdj0YJrwMPnvkg
	 2wuKSLNf21phfzbj2ULqQPDkwIBxUZo2nPauvs2kD7mXbPa0jSpyHRQ9wpMEEsRSy9b5aKVo6GUi
	 8pKaYkXx3OLpK1+5tOmjQBf5Jefh8q3qYVAaf0rniFWlvUtmXlgyxfnklxfzt5CNqfJmoXekvEyP
	 glROCY/x8TTizJrtuizNvIPTYVjfd4K90og0H3gfOp85jJMpPGFaywD2kJ/i3H4mWWLmUofNVrJv
	 Jh04oBs56KsE3Y6G7hqph9HTQMk1tcxNCcCF2UmM8PcXTlbaOF6FB4HPmICCA6CLN6Qc1gF6N35o
	 mmfZVlF99hvH1hmUVi+pVVZggRjTQzARgehgdnNfvURSBEw+0gqDXBVZFf6hY5auWGYTSBMzCkRu
	 dBBnFd1Q0G5GJQ4EFZtp7pibmIK7sZLSiO7i3potYLfg/+YosaAf6cTH28Pa10SmIJhDkB8ZcAK+
	 FPiRk=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: HaiFeng Zhang <3168522529@qq.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	HaiFeng Zhang <3168522529@qq.com>
Subject: [PATCH v2 2/3] dt-bindings: arm: rockchip: document Firefly AIO-3399C
Date: Sat,  2 Jan 2027 19:31:23 +0800
X-OQ-MSGID: <20270102113124.114108-2-3168522529@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102113124.114108-1-3168522529@qq.com>
References: <20270102113124.114108-1-3168522529@qq.com>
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

Add the compatible for the Firefly AIO-3399C board.

Signed-off-by: HaiFeng Zhang <3168522529@qq.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 687823e..f7b55c7 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -173,9 +173,11 @@ properties:
           - const: firefly,firefly-rk3288-reload
           - const: rockchip,rk3288
 
-      - description: Firefly Firefly-RK3399
+      - description: Firefly Firefly-RK3399 / AIO-3399C
         items:
-          - const: firefly,firefly-rk3399
+          - enum:
+              - firefly,firefly-rk3399
+              - firefly,aio-3399c
           - const: rockchip,rk3399
 
       - description: Firefly ROC-RK3308-CC
-- 
2.43.0

