Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796224922;
	b=uk08d0mJ7e1jlrRQ+XZRPuMcU4z51abZwLymu3tr4Db12p2/EMXjvEtXbYxCFVU7l4pt
	 3mCu80odbEfY6Zlee3ijgkc+EhTbnfeaKFWqDvRb+vBAwh6qkr4g3/75+IC5mgJGb7LhR
	 eCRrsu4EQRENKZkcsITbef2tp4tcy3R6kpEEYXh/sZUqHji+BBEb7EKzotuQIHjRPH6Z8
	 bCswp3mOHDZj4cxDN4j7gfodhEocrCTooRbS2ooVByeeBfKEKgcL5eR9nAcJLbg3/uslB
	 EptklE0zk/M2qTH3z6DPkKCpOj+xhxYqwBQMv5wnsuO/PZ5unnwzqO+1899Ufhh33qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224922;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=61UlToY13TvSwwcocKDYyejjoT9WGv3HL1erg4Usm28=;
	b=SFohQVXUGIL8Tfdz276mQ+slTQAuPA0NCdPkq4NgUPrlMwnrQefjiqvs/X1eaPOkik4y
	 ISapDy7qEzqcA/Pq4PFMThKGLe0eK8u2NqQd3UicVlrPlGHaOGs08pfrFEz4HSfAZq1fl
	 0ZcpMN32SY6JUU5CdEuj4XqrbtjwyRwYAzzlHjj0W/3d5YcEApljupXXv+IjquAsxJkJa
	 Ueep1AkilN4Itmaw4E7gL1tI+CPTiDC2b4mgN9e6XMFlh56IPBNi4323o9IKhSs4QyUnR
	 w5TjBBp11PCZal+25W5zUNxum4tZYlPF7RVrNhlwrICcNhiRZokugvoqh3E9xCTJPtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vuvxmnr5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE56606A31A;
	Wed,  2 Dec 2026 15:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vuvxmnr5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796224922;
	b=ne62HzatdAYNa5GZ0iDpzNqICGXT6A5lDe1FNFRxaGA5t9NHoaxBCMdPGoWTOySdkw1N
	 hLsX8fISroTx3GAfnCKoGXDDSHQiH9b3aAvsaC270s3HUQeUAdy2LM9fAt/vd/7+5550l
	 Oh8lA3vAGYl4uVE1szeIewmgivZbRQ5UFY4FbfnVQAgzsxlKf2fy079Q0Kq7nYkC+lEJr
	 qyWj3eu8T22RmtGssvyndRa81BFfl4Z1j1DBdY2MaPK9Bjg2Ue7wt6ZBQ03hvkzgVM7rY
	 nMESZpm8XzZ/OLsLQi777yt3P7iPRajMyBZyUMAZZI05OwSHmF2wMM5uJpAkk2s6W2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796224922;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=61UlToY13TvSwwcocKDYyejjoT9WGv3HL1erg4Usm28=;
	b=caa5MDAPYrhoZ2DBDGsB9ftU5wWbil7PBu296yhMYoAgvEq1RKY1h+1mSRb7iSwOlFMB
	 +3SMXjs3krIRGWD684N9jyM/mWW9KCR3McCaLI2kuMcvIE1r3f/dk2nXJUB3ZPZFdYwXr
	 xdM78o8BWdhAhO78VIwI4YlaPOz+RBpIwdNzAEnXxhdI9d5TbwObv/j2maZZ/X34TO2Id
	 5U6MwETCMlUBPCcLEdAxekoJ/VMcNWyaO1xtJDwnz/FGzzRgvf1uR/vc3GmODORLsmuny
	 rH9o9gAeja/mST8U2BQqkGzeoIMJQOYL92GMSrJQ3PbVXCTccDlx2IjWI0o7tTcEL1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BBFCC1F00924;
	Wed,  2 Dec 2026 15:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224922;
	bh=61UlToY13TvSwwcocKDYyejjoT9WGv3HL1erg4Usm28=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Vuvxmnr5zedSxwYbKAbV7JA5TwzVfhoeRCzhYxfpDonCLlXNuP8dNfr6uThMk/eSo
	 1cApIwSZ13uCpcE6iI2qJ0uZjlQ1CzaN31GHfFxmieDrRJklKeLnBOHcsHHCfXp/uI
	 zXS5WjEFo8zCbQCzRYxD/pCWnf0LA3kc+BU0Jg+ykp5HEW1w+VFf0MVnsRT8DbI/dL
	 lMnryNip5G29J69jqn25N1LXnIYHInFudjmjTJGlrvSlJ4E7wPKLF+eqCZSUxSjKBL
	 VUVKSQ4QjVA6zx2iDjYwkRLR5fAtUP0lQ5pTXasFGBXHGXMfJ6oZ3autKlPtyqkIoX
	 1QelQ9G9c8vKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 352944F4CD;
	Wed,  2 Dec 2026 15:21:33 +0000 (UTC)
From: Aleksa Paunovic via B4 Relay <devnull+aleksa.paunovic.htecgroup.com@kernel.org>
Date: Wed, 02 Dec 2026 16:21:28 +0100
Subject: [PATCH v5 8/8] riscv: defconfig: Enable MIPS SoCs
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
Message-Id: <20261202-p8700-dts-v5-8-9d8829ef4841@htecgroup.com>
References: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
In-Reply-To: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, 
 Djordje Todorovic <djordje.todorovic@htecgroup.com>, 
 Anup Patel <anup@brainfault.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Inochi Amaoto <inochiama@outlook.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Conor Dooley <conor@kernel.org>, linux-riscv@lists.infradead.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Paul Walmsley <paul.walmsley@sifive.com>, 
 Palmer Dabbelt <palmer@sifive.com>, 
 Chao-Ying Fu <chao-ying.fu@globalfoundries.com>, 
 Aleksa Paunovic <aleksa.paunovic@htecgroup.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796224891; l=702;
 i=aleksa.paunovic@htecgroup.com; s=20250806; h=from:subject:message-id;
 bh=466tDeyPbrAH0ZZbXJHUmWZAi2oQm3IXvaEsJZHNtNU=;
 b=vBA7uuAU32zrpiWEEzEL9s+W4QUBxND/a11MZnvlP/q1JFQsOwzNzIuz7+WoyNIFxgz5QDx5k
 ONimGJbIZWmA11ydPrPMD8PwAcLhYQ78hLrkN1JS5f3ymjzHmcjAkLp
X-Developer-Key: i=aleksa.paunovic@htecgroup.com; a=ed25519;
 pk=Dn4KMnDdgyhlXJNspQQrlHJ04i7/irG29p2H27Avd+8=
X-Endpoint-Received: by B4 Relay for aleksa.paunovic@htecgroup.com/20250806
 with auth_id=476
X-Original-From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
Reply-To: aleksa.paunovic@htecgroup.com
Content-Transfer-Encoding: 7bit

From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>

Build the MIPS P8700 Boston dtb by default.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
---
 arch/riscv/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 04ae305d5511bb0760247f50d4b69b1e3a00527b..1b0b5346603934058d8348ddb3aa9d7616af999c 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -26,6 +26,7 @@ CONFIG_ARCH_ANDES=y
 CONFIG_ARCH_ANLOGIC=y
 CONFIG_ARCH_ESWIN=y
 CONFIG_ARCH_MICROCHIP=y
+CONFIG_ARCH_MIPS=y
 CONFIG_ARCH_SIFIVE=y
 CONFIG_ARCH_SOPHGO=y
 CONFIG_ARCH_SPACEMIT=y

-- 
2.43.0


