Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384625;
	b=jCPUgA+KD/P4++waS97zaXm1E2lPhCI43HvIAdoUuidefIz5bphwkrIUWUE/e+c04588
	 wXk45tzYX4slLfKo5MihxJlnG/OT3RbQ3LVsefqk6q4OtVHrLgPdV68k4Gq7ozwsyqd2p
	 UNvVIQ2+BlKUyCojYm3mF1rRiZNNcgZWI45wA1tGDzG0rQh0PAqTBXoPICUMnsRMLDReX
	 A0P4Azb1lYaROBTciAgPAsTb54XXc4lKclJBsEkUJc/IatjNGd4LDjdX/Y9Fao7Q+1INB
	 92SHl20sxn9zUEdOeem2P1KgDTm/TgPg3SRZfO/ABaog5MxgQsMDUS9zgPJerqYS0PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384625;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZRZJmadYtVt7ibXGYH9I9ylrrACdnRlnh25c28bcukY=;
	b=xZVpN3R5CpObaoxtchCw7akbqte9ZL7lBO4TdfKAGrC9IWYa2/yLo+B2+M3188XpC4RQ
	 DaagaY5C7eVPYtJYzQgezutw60qmbq4hTqRaMRaztQqByZ8uXF4Ubk7GiQDKGZ4GgDtyg
	 A9PpICTLNicowyMohpKad4cuozf+T6VmdyphtdxEWGFagkvkDwEk+jQwZ+EzbNm1dyDr7
	 0Ol1qssgqAB/ayzk44Tu31lRZ8HBx/VAp9k9qeedXxjmOzExaMoO58d1Z2q8ly0LCU68W
	 ap77yXr5Uag2655UxMr+YbFmRRpfb4FYkSKRN+J1BdKNbbTgCQB00KI1gZbkB8x+lJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kp0qBxqs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 353C5606A682
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kp0qBxqs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E35241F01566;
	Wed, 16 Dec 2026 01:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384625;
	bh=ZRZJmadYtVt7ibXGYH9I9ylrrACdnRlnh25c28bcukY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kp0qBxqs2/TE8F4EnAuP84nn+3O1V5wbJY659BIhu7llEq33XANcstf+UBBMXi0yL
	 2hC778eBvyZtCuwzu/k03r79E0qDAIM12GCv+1H7VcwYblMMtI6jgoCViv86OdMR6i
	 2jBmhhS3EJB1P7Q8OTabWv7nlxu5B+bWme1w87oYTtDx9aS+LIBlFUKb04xVaKUEwn
	 zTUjbS9ufIYE0R0d85PVgXw+l4EE/OHMMj9mfigZiCdaMsTFDcbqwAwTICCOG3noBc
	 TBcjU5kW+bN2gJZyfwfOFd4/KfVERUal4eeme2goKVZvDvGUPSvzWX/feG3CSXtHn6
	 nfB+XJieGyyZQ==
From: Danilo Krummrich <dakr@kernel.org>
To: arnd@arndb.de,
	gregkh@linuxfoundation.org,
	richard@nod.at,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	graf@amazon.com,
	aliceryhl@google.com
Cc: linux-kernel@vger.kernel.org,
	linux-um@lists.infradead.org,
	aws-nitro-enclaves-devel@amazon.com,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 8/8] misc: nsm: reset the virtio device on removal
Date: Wed, 16 Dec 2026 02:29:49 +0100
Message-ID: <20261216012953.2904373-9-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216012953.2904373-1-dakr@kernel.org>
References: <20261216012953.2904373-1-dakr@kernel.org>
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

nsm_device_remove() deletes the virtqueue without resetting the device.
This triggers the warning in virtio_dev_remove() and leaves the queue
enabled. On virtio-pci, a subsequent bind fails with -ENOENT as
setup_vq() finds the queue already active.

Reset the device once both users of the virtqueue have been
unregistered, just as on probe failure.

Reproduced and tested in QEMU using sysfs unbind and rebind.

Fixes: b9873755a6c8 ("misc: Add Nitro Secure Module driver")
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/misc/nsm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/misc/nsm.c b/drivers/misc/nsm.c
index 6764940247a5..c4e7913bb98b 100644
--- a/drivers/misc/nsm.c
+++ b/drivers/misc/nsm.c
@@ -481,6 +481,7 @@ static void nsm_device_remove(struct virtio_device *vdev)
 	misc_deregister(&nsm->misc);
 	hwrng_unregister(&nsm->hwrng);
 
+	virtio_reset_device(vdev);
 	vdev->config->del_vqs(vdev);
 }
 
-- 
2.56.1

