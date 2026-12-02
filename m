Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232071;
	b=PJIPdDds+ISIAirE3UO0b1wZj3gYI2jjj9Wlh4FtOExdo+pO/7aw+t1qo2O2fFWQ+vOB
	 H6f13hkLxnDYfCellG3OasKyjX+BMhbjHxGjcf7jN6sR0tdVz7vHQMWicmfCV4c/JSxLa
	 8gDjQExwijlgoKNSpUw7yVwLncJID+G83ReAaqvGR88YlMfTWlzGTZqyRD7ohDLUX8QLy
	 qvA3gyWj3vP6PC7xVSvz7kialdPA/dwqzAntDhy9LW/jxKTm3BEIL6gzPl14v6JkQcZdD
	 HopBd65HIMV8s2T+UtwGdGjD9kddNIo7UvZsAFe4fJsfZckQWJTgO/HHH7vVxc7gHjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232071;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DPR12wEloScgVA0H+86kkzlKf2Lpwsg1rQr3ogkgdBY=;
	b=dxPOG3y4A3SgxKCixFnUwmCH29kz4awqJXTUVqVHdyPqb9hU45ffbfMZf/bXNXs1gm8u
	 G8pCisfr0DmxE/G13dtl7bDqBka8dhfNqxF5y+/WHMIIgyJ9gycjPEaUW9lWtvaw/GFiJ
	 xKUFyigq+MOC0rvjuuaaFf2lRRbhR0we92Cfjijck5tFELXa09UQW29osvQ/3fPDbsa2H
	 OsoGNT/ZxopJbZOG+ncIL9DOG+udrBJMRME56SIWmETOKDdv/lE4dcUfBf9u52RhxuC7E
	 +0y2VlAXQMzPFPWVd6kUy3r7jo2morxRxddeDMtb8P/k3j4+UjHN35slVc91zrUycSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=rxdPVgkI;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38686606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38686606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=rxdPVgkI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796232063;
	bh=jUXTPclxv8BynvkCIGIGud/+EywucLBPardnCPa8fIc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=rxdPVgkIFm+GAzCJsyRrDg3p9Nb3T+O95SfTl7yyFKcLosYIt2jswX+du2XZuLDIX
	 dHU5Med9+ZUn5g017v/x0vcrzxCX1DGI2P5TkcqNO45dPNHJy6oPWJws+IcmByYfQz
	 rq8utkpTll4KxMbaLRdabFuLmesYCaYCT7XgOe74=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Wed, 02 Dec 2026 18:20:31 +0100
Subject: [PATCH 1/2] microblaze: Add a PetaLogix ML605 configuration
 snippet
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-nolibc-microblaze-v1-1-795490036c34@weissschuh.net>
References: <20261202-nolibc-microblaze-v1-0-795490036c34@weissschuh.net>
In-Reply-To: <20261202-nolibc-microblaze-v1-0-795490036c34@weissschuh.net>
To: Michal Simek <monstr@monstr.eu>, Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796232062; l=1168;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=jUXTPclxv8BynvkCIGIGud/+EywucLBPardnCPa8fIc=;
 b=wi5Sj512Pn396oBvbF4hXErkuKvPDwYeDOaOLsQPAb3qetTm09qMA+5F7NJ5wliNq6xmoNr1N
 e0OyU1QSaU+DIPFdsMaK1gZZztPDsM30FAzHq3NkaJLHOCd927lBbZm
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

On microblaze the kernel configuration needs to closely match the
hardware one, otherwise the kernel will not even boot.

Add a configuration which is bootable on QEMU's petalogix-ml605 machine.

Link: https://lore.kernel.org/all/5cd8df03-ad51-460c-9b20-3bf288831b5a@amd.com/
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 arch/microblaze/configs/petalogix-ml605.config | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/microblaze/configs/petalogix-ml605.config b/arch/microblaze/configs/petalogix-ml605.config
new file mode 100644
index 000000000000..e7550f16d24c
--- /dev/null
+++ b/arch/microblaze/configs/petalogix-ml605.config
@@ -0,0 +1,12 @@
+CONFIG_KERNEL_BASE_ADDR=0x50000000
+CONFIG_XILINX_MICROBLAZE0_FAMILY="virtex5"
+CONFIG_XILINX_MICROBLAZE0_USE_MSR_INSTR=1
+CONFIG_XILINX_MICROBLAZE0_USE_PCMP_INSTR=1
+CONFIG_XILINX_MICROBLAZE0_USE_BARREL=1
+CONFIG_XILINX_MICROBLAZE0_USE_DIV=1
+CONFIG_XILINX_MICROBLAZE0_USE_HW_MUL=2
+CONFIG_XILINX_MICROBLAZE0_USE_FPU=1
+CONFIG_SERIAL_8250=y
+CONFIG_SERIAL_8250_CONSOLE=y
+CONFIG_SERIAL_8250_16550A_VARIANTS=y
+CONFIG_SERIAL_OF_PLATFORM=y

-- 
2.56.1

