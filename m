Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203244;
	b=Ncq62p5oxskEcSXJGZKhyx4E0kkpUWiQNojKvi3jgcgFZLSuZPwsZZ+ArcTIOi80uJYK
	 zUojidAKkolyfP6gZF6dnmfDGsmEcuhN6TVGYOTlRfpm0l15OOBD4NYRacENNuncWCMWG
	 K+VG1vOHvztdoUwQDx8HAH+Ml3QY/FWBYsNOxF0B+XzPez/5kK6ylsZEcWObLmrfFtcLj
	 38PFWzVyvjfXVs8vlzncvUskahuaZjxsAHxjoBDvqOjyKYlNALM7K+AhG+/xS5YwDjSGZ
	 XtoBLgfEdxNcS0kU0q758res2zYHFJ7HGgQ+5u3pvR4F4N40yHhRCRl/4nCGRIW9NVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203244;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pvWCpzlqsr0OxQ2nug16PfyLXNE3MvgizQIE/h0/n9k=;
	b=gpkEir9aeh4ljzTF44QgjP/gvMNST3eaOu43HVKt7t6RJb3xf0miNgBRDAnWeIyzFOko
	 LS0B3la06EDp+R5+yaYwsNJ2uEEmaWMgI9k4x3GFEFYuB/FPlq9cYS3tnv7UnRPxas4+/
	 a09hnZ30hGggh7/rsN7fPI5FS1XI8UNw2mDorl2XPcZbRJTCIF0+uZD094nMP8adyoLE8
	 1j1NzCfiN6TjaKViyJcJzTPJ9zSNA7vhbF0G6Xn1HKw+ADzun3E/tAOxKvLnqVhZ3+1k2
	 RkOnx+ivknRNnQLowQX46wZii1G/KxV4NV8x+eK1qVvSlTMIU9Qf/r9uGhKF5ehUeRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jn0x37ZM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55599606A685
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jn0x37ZM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 250FB1F00929;
	Wed,  2 Dec 2026 09:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203244;
	bh=pvWCpzlqsr0OxQ2nug16PfyLXNE3MvgizQIE/h0/n9k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Jn0x37ZM5oef5Ozb/QRgZoAaoc1K7K2YRV+v7ZghDWy2x+Jg+9X3gIu9pHuKn733u
	 48Ew5Z8K8OYVAj66LDpVEtTwe9LKYRbC3Sn6R5Mv6+PY5PfnvDApy6pFM7YsYJk7wG
	 9U5EvSIWvUyFs3a+vUnVvwrGhdFKy8KNf100NT4v+1V21lpunP06GEohsgrLqKp6L9
	 pxMcj61bnS+TVYCaCz4jO2XXUORaZbG3XmEkNywcns/b1J1cMWTxBahZnIt7IMpwHo
	 iB+LZ8EzibgEQxwSRp47LNkIeWm/8uo5V95wURJRVeaQmieqBaW6ZDgrvAsgfqoG7/
	 CIB6oibFFNIVA==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 02 Dec 2026 10:20:23 +0100
Subject: [PATCH 1/2] MAINTAINERS: sort the namespaces entry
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
Message-Id: <20261202-work-maintainers-namespaces-v1-1-2844db1bc43b@kernel.org>
References: <20261202-work-maintainers-namespaces-v1-0-2844db1bc43b@kernel.org>
In-Reply-To: <20261202-work-maintainers-namespaces-v1-0-2844db1bc43b@kernel.org>
To: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
 Alexander Mikhalitsyn <alexander@mihalicyn.com>
Cc: linux-kernel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1510; i=brauner@kernel.org;
 h=from:subject:message-id; bh=X7Akyh/oaw7i7e6o6MANjzGmbLasWG23cX8wYTfLQFU=;
 b=owGbwMvMwCU28Zj0gdSKO4sYT6slMWTzP3oywyn2RfJjw85vfSvW17c9XddRfMtI1lf62Y/VX
 ucWWXAndpSyMIhxMciKKbI4tJuEyy3nqdhslKkBM4eVCWQIAxenAEzk+HZGhvne8iWtEZIFbxSf
 7bsbeV6xtFi4Yf9e6Upupk63/cXZfxkZdiv9Zl7e/sl1qgyLwr13IT/N3Q4UzSnqe7MnS8CQ+4s
 HLwA=
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Move the entry in front of NAND FLASH SUBSYSTEM where it belongs.
While at it, sort the file patterns.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 MAINTAINERS | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb2b8..ca6d3e9846a6 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19250,6 +19250,15 @@ S:	Orphan
 W:	https://www.cspi.com/ethernet-products/support/downloads/
 F:	drivers/net/ethernet/myricom/myri10ge/
 
+NAMESPACES:
+M:	Christian Brauner <christian@brauner.io>
+R:	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	kernel/pid_namespace.c
+F:	rust/kernel/pid_namespace.rs
+F:	tools/testing/selftests/pid_namespace/
+
 NAND FLASH SUBSYSTEM
 M:	Miquel Raynal <miquel.raynal@bootlin.com>
 R:	Richard Weinberger <richard@nod.at>
@@ -19262,15 +19271,6 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git nand/next
 F:	drivers/mtd/nand/
 F:	include/linux/mtd/*nand*.h
 
-NAMESPACES:
-M:	Christian Brauner <christian@brauner.io>
-R:	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
-L:	linux-kernel@vger.kernel.org
-S:	Maintained
-F:	rust/kernel/pid_namespace.rs
-F:	kernel/pid_namespace.c
-F:	tools/testing/selftests/pid_namespace/
-
 NATIONAL INSTRUMENTS SERIAL DRIVER
 M:	Chaitanya Vadrevu <chaitanya.vadrevu@emerson.com>
 L:	linux-serial@vger.kernel.org

-- 
2.53.0

