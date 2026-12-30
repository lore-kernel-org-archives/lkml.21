Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666007;
	b=rlfEYO5xX+ZMnWUsnXdWjHe2L7eB4/vZl5aPVOOzC1HGBkV2wUJ/LO6rK45yXzy0IAnI
	 MGzZrTqFGYCOfHD+b4hN4hFYN2B0i5zEDfoHt1JPam1JlUP6URn4loefAVdi1LxWUBhAe
	 rRpKWptbDjBEJ+CbdaEWeF1AoHrdjFNjHx7QdbM658IrDaZ/7IMvEhYEt++y3CsMNaCt+
	 D0sMBX/lY/FeYaEmpU2F38SPewpYO8Dkhq8C4p5cHUqLUBnv37ItTLAlDINbE/IHryEyP
	 SrRdXXfPl/hUhVPgZmKMawlGQ8SRAlW/Mb3wvwKqYTM2garx4d03nvVZY9fql5HoARA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666007;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=LpTMZrMpU8imGYlY/D1QR/ruFBFP2CHJh6aE+gMArbA=;
	b=XCy+zvb/EN4r/EHdjo5BBfhYa3io2XhgSQVkVtBZ5LOVyGuU/n49QEZOklOspDT14nOp
	 snH+Yz1rd6m+1TrbGob5iTb24utE3MmRXVcDvuHmhn2SkTT/HMs5A806ugAw6g4uovIWY
	 qGQj7FWZ7bXGM3a4wW48ban5TskYEHQAcZa+fDdV1LBUtZqsnUXo8UKi1GlEMfeQxoJb3
	 neCmkzyRg8Ali6Qr7TcMpcr8QZnarvAhOgj92dxUdDxwF1JQ+YkqO8U6TrL1kMMr87JAl
	 lp8WDvegI5GjEpcY3YxWX5gtq3dhIMmC4M1GzVO6CzXb2kOZmp7WR+f45aZs6hpCyKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DhtVGhaX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DB5606A692
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DhtVGhaX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 580271F000DA;
	Wed, 30 Dec 2026 21:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666006;
	bh=LpTMZrMpU8imGYlY/D1QR/ruFBFP2CHJh6aE+gMArbA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DhtVGhaXdK4vemD81YGDcMECDMLUR/i6k9pizlHEFgPMVMXKYCnuJYum/UnraKrCO
	 k/tPEfeS+gIWX4xWlLJQ6ZvrSu4zAki4vKGy9i7yb5WgMGgAW3hudxWclrFrIVEirm
	 ZnmLlfP+MdpzZUhBgOW08Vskp3HoQZQlWZQx76LunzDf+Gsa/Z/Er4xesL3Fp9H23m
	 EjT8EEODeoLbb+MR1LQqL/qwVARVSWaE//sSIGXIENzsMtSyan4au1aL+eWlyQP1S8
	 YbhDtdmqYbhuSvZ/WrGDqbZevwl1KScPYvBjWNALvUk1pMz1eYmaIBE71e/2IsoGbO
	 MZU/mIrOv7tBg==
From: "Rob Herring (Arm)" <robh@kernel.org>
Date: Wed, 30 Dec 2026 15:26:12 -0600
Subject: [PATCH v6 01/20] accel: ethosu: Prevent command stream export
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
Message-Id: <20261230-ethosu-fixes-v6-1-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
In-Reply-To: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

Command stream BOs are validated at creation time, but the generic PRIME
export path can expose their backing memory to a DMA-BUF importer. The
importer can then modify the command stream before the NPU executes it.

Reject PRIME export for validated command stream BOs while retaining
generic export for data BOs.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
v5:
 - No changes.

v3:
 - new patch
---
 drivers/accel/ethosu/ethosu_gem.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/ethosu_gem.c
index 9afe2549ec84..c046aee42687 100644
--- a/drivers/accel/ethosu/ethosu_gem.c
+++ b/drivers/accel/ethosu/ethosu_gem.c
@@ -6,6 +6,7 @@
 #include <linux/slab.h>
 
 #include <drm/ethosu_accel.h>
+#include <drm/drm_prime.h>
 
 #include "ethosu_device.h"
 #include "ethosu_gem.h"
@@ -30,9 +31,18 @@ static int ethosu_gem_mmap(struct drm_gem_object *obj, struct vm_area_struct *vm
 	return drm_gem_dma_object_mmap(obj, vma);
 }
 
+static struct dma_buf *ethosu_gem_export(struct drm_gem_object *obj, int flags)
+{
+	if (to_ethosu_bo(obj)->info)
+		return ERR_PTR(-EPERM);
+
+	return drm_gem_prime_export(obj, flags);
+}
+
 static const struct drm_gem_object_funcs ethosu_gem_funcs = {
 	.free = ethosu_gem_free_object,
 	.print_info = drm_gem_dma_object_print_info,
+	.export = ethosu_gem_export,
 	.get_sg_table = drm_gem_dma_object_get_sg_table,
 	.vmap = drm_gem_dma_object_vmap,
 	.mmap = ethosu_gem_mmap,

-- 
2.53.0

