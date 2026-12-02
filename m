Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.42.104.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203279;
	b=5jutdipqDtH5ObD8w0woLRUJJaAZjM32WdXK3cMzGsESFW/1Q4iAebVLslbEev+yphqx
	 ZVIPSx3Tqctw64HB0d7V3T6gJkG3x+doy4O4/ZF4GfWTBUmkq77ENHWkkhPeKol7hgOBo
	 9iBLnw7JS1u83i9ldaOMJFg51+qHl4fKGkJiLTN3LBzZsVmlbQRYN4x73nj+BDcsfvBBj
	 R5dkaJOYOwNLGb0TEdsLckpDZYP0GZHHFimYO+tsj1KwSkPe4M9188UHhndpVXNQFT6jG
	 fMLemms3XNPj2J5qqvXiQ9Fs58jRxdqt8KHuaC54J4LDWRkoD+x3EuJmiVABObJ/QQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203279;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Source:
	 X-Source-Args:X-Source-Dir;
	bh=ZQ62lpZgoFjCWJ835uuI5LOYNCOGsaxXLheLfDY3Uyw=;
	b=3cNGL7+SRnDPUeYcDtLNj1i+tJKN3GowsfN1LBUtdgcyxi7egKNdSSD4jpbJohfQgs0C
	 MC20SjX6ipAa2w4PGWHEMC9uwbaP6J69I0NOKwN/wM8Qr3Mu1Aay6gGap/CU/bRXfAcO2
	 VNURANFoJh+ORFDRFdPIlZn6480wkElRKtC4rVhnVbm5gNBztU/i1wIJvKXQe015jCfk+
	 schTu92GfOIMHi8FSBBP8T0uK4SPLRIWa4x6AAh/1Mu7jxZa/c/lC+oQfkq0mHXrwOQEZ
	 zsspUIMbmAN1JT9YV8rKgCdPIGZzRKG1vorDDI0XJMeZ9ShI3T0et7cWAum9CYYQr0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=superkali.me;
	spf=pass smtp.mailfrom=superkali.me;
	dkim=pass header.d=superkali.me header.i=@superkali.me header.a=rsa-sha256 header.s=default header.b="Y/w3DSvg";
	arc=none smtp.remote-ip=92.42.104.18
Received: from fr5000-r.dnsiaas.com (fr5000-r.dnsiaas.com [92.42.104.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC9F606A331;
	Wed,  2 Dec 2026 09:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC9F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=superkali.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=superkali.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=superkali.me header.i=@superkali.me header.a=rsa-sha256 header.s=default header.b=Y/w3DSvg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=superkali.me; s=default; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=ZQ62lpZgoFjCWJ835uuI5LOYNCOGsaxXLheLfDY3Uyw=; b=Y/w3DSvge613YDDyvEP1j6mXE0
	NJlke5jn8eHyszu9eVJqIxtCU/qdd0TKECPBFngsYYCc0dLWf/qUQyI4t48rFmt1sfQJNpiP/4GcQ
	Q5xtvP+S5tiMoUJiyEcvxrOZLxDSgkpkOwYOcQmrDav7kyedjCff/iTk4XJYyQt7bWbWfjaHWwv9r
	up5GwSwFPh/NemTxBwY0inP6JAIwqk0y/7SbKK69cNV92UgUR0gT/QsgodKHoq0WR6haEcsEhHF8v
	M+51x+eIdKpSzXR1nan2OMJUgpQD9W0aD7if2hfzXOQG7kWPCN3mHhmQIDIZ1hbH7S2osD+aN+hXd
	gtgaZNmw==;
Received: from [81.57.40.39] (port=57552 helo=vscode.iliadbox.lan)
	by fr5000-r.dnsiaas.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <hello@superkali.me>)
	id 1xYgWV-00000001LgX-2DKm;
	Wed, 02 Dec 2026 10:21:11 +0100
From: Daniele Briguglio <hello@superkali.me>
Date: Wed, 02 Dec 2026 10:21:10 +0100
Subject: [PATCH 2/3] arm64: dts: rockchip: add GPU and NPU power domain
 supplies on yy3588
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-yy3588-dts-fixes-v1-2-3a6316af5df3@superkali.me>
References: <20261202-yy3588-dts-fixes-v1-0-3a6316af5df3@superkali.me>
In-Reply-To: <20261202-yy3588-dts-fixes-v1-0-3a6316af5df3@superkali.me>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniele Briguglio <hello@superkali.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796203268; l=1329;
 i=hello@superkali.me; h=from:subject:message-id;
 bh=dufM+jkf6KsWqflChY00izh+RgrxSocLZBrEL1v23U4=;
 b=T7DMX5/sRRxEQtK6UmNxO55f9EwbvvqmKtISRaYIKHSOEy2fmpQCjIO9NhseeBY0lJRBYRb4I
 +egCQ4oovYFD3JZxnEf4c1wv90LxziieZSwkJ1cQthk5geGS6mu6rGf
X-Developer-Key: i=hello@superkali.me; a=ed25519;
 pk=5tynRWQdL93CDcapJ73FkcCRY2PeBOJOIAoIhRig53U=
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - fr5000-r.dnsiaas.com
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - superkali.me
X-Get-Message-Sender-Via: fr5000-r.dnsiaas.com: authenticated_id: hello@superkali.me
X-Authenticated-Sender: fr5000-r.dnsiaas.com: hello@superkali.me
X-Source: 
X-Source-Args: 
X-Source-Dir: 

vdd_gpu_s0 and vdd_npu_s0 are enabled at boot but are not always-on, so
they get disabled once they have no users. If panthor or rocket probe
late, or get unbound and bound again, the power domain is then enabled
before its regulator, which can hang the system.

Commit f94500eb7328 ("arm64: dts: rockchip: Add GPU power domain
regulator dependency for RK3588") fixed this for the RK3588 boards of
that time, and the boards that enable the NPU do the same for pd_npu.
The YY3588 came later and missed both, so add the two domain supplies.

Fixes: 66f407e2c3b9 ("arm64: dts: rockchip: Add Youyeetoo YY3588")
Signed-off-by: Daniele Briguglio <hello@superkali.me>
---
 arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts b/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts
index dd1f78a4a3e7..dcb913cbc280 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-youyeetoo-yy3588.dts
@@ -603,6 +603,14 @@ &pcie3x4 {
 	status = "okay";
 };
 
+&pd_gpu {
+	domain-supply = <&vdd_gpu_s0>;
+};
+
+&pd_npu {
+	domain-supply = <&vdd_npu_s0>;
+};
+
 &pinctrl {
 	hdmirx {
 		hdmirx_5v_det: hdmirx-5v-det {

-- 
2.47.3

