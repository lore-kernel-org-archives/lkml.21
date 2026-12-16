Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384604;
	b=FQloA8Q6MMAI3KLifm6BHdh3NtkMJ+1DGeJQIcBUMRinl1qT9Lgvin8P28xEqZJ4o02j
	 bvUd1OtgMY8O4LMxj4s+hht+n6sitTl72WlXtf/ZB7W5DMMDP7/DY/qSQ3YxcWLNs4C4r
	 bVJexbtAOrRldMYJRfYu5aQFv8Aj4uGyT5aC7cOERI4hYxQ2QpKG2lfxQJSdcnbmrfyih
	 DzeML2Q1VJKJ4bXhCl0hc3Gn3t5kcknMvqwt7hkk7eEQjw70DXzaQGke+X3KeYxSdOfeS
	 GjkitHoLRS/xut0x1jdeMPNerQHDKMZ3XejEfDem1EAzJh02nevEV9fBLLvIdvgie/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384604;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NjOir0ZWzks2Ph7LdmrnLTh8oyFYRydjip/2qgXoDWk=;
	b=wNdwNt7lqJJYjOIowvqkGT4SboQHlhTjZ6yOtsAZK+UI/gSKFejEfOEO5kMqrU9gq9q+
	 oybwkyQeJRFbrsXVQkKdKdLo53hIlmfN7QrT1LMpA0H17znHVH1YqcmYrbT1xwkBAJstF
	 JRKtgsIcOzEYiqE7MUw28FCgLdPAcRGHwLgJTvRcw+yBA2JFy9AV8LSNFRtc6IyrIjtrb
	 GSOdNuQa7QNDKA4fdXxYSGOj4JqwHpgPKXgRjjw1jQz4aNMW6zTAEKkW5DKsm48QEk1+Y
	 /ySa6Iah8QL2uRuI8KJ+T2xv6ADYbPAo8aJmY0Q/uLKuOWlrYxfgQDDNktwXtkrAX/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BPA/JZ/Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F09606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPA/JZ/Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CE0C1F01565;
	Wed, 16 Dec 2026 01:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384604;
	bh=NjOir0ZWzks2Ph7LdmrnLTh8oyFYRydjip/2qgXoDWk=;
	h=From:To:Cc:Subject:Date;
	b=BPA/JZ/Y/Q1AN5Hu8HqE99YvDtMxI8Z2P8LVPzdXlriiW7I23efSLafACkHwqy0HU
	 8zk/mXW+wP1ILCzObBhXwzrX7+E7LF2id/ZrtIcLZFPxPHjrLFofH4ku6WqcQcbxol
	 vbtInKiuafDPDMW52DFlaKG/3OBfS0Li8UGaO7C8g3yxSqBzeSK17yTvkpKHyt0rku
	 xUp9f4nB4UPTmHnhOe7ZW1gldE+Ip2BGa1Ff7ih+JSMsmipKqzuWv9xz14A9fJoWjg
	 mDtaXS7/vc42vQnlbrOe10mP0ave5avpErwYK5rHolkHlmwd0EJep7CiiWPc4qA/HG
	 iA54aUalAamvw==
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
Subject: [PATCH 0/8] char: misc: synchronize file operations with misc_deregister()
Date: Wed, 16 Dec 2026 02:29:41 +0100
Message-ID: <20261216012953.2904373-1-dakr@kernel.org>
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

Currently, users of miscdevice can still receive file operations callbacks
after misc_deregister() has returned.

Consider a driver registering a misc device in probe() and deregistering
it in remove(). Userspace can still issue ioctls on an open file
descriptor after the underlying bus device has been unbound from the
driver. At this point device resources (e.g. those managed by devres) may
already have been released.

Today, miscdevice is pretty much a thin wrapper around a character device.
Once misc_open() has installed the driver's file operations, it's up to
each individual driver to take care of this synchronization.

This patch series extends miscdevice to provide the corresponding
synchronization. For this, drivers can opt into using struct misc_ops
instead of using struct file_operations.

For drivers making use of struct misc_ops, misc_deregister() guarantees
that no further file operations callbacks will be invoked and that all
ongoing callbacks have completed by the time it returns.

This includes ->close(), which is called on final file release or
deregistration, whichever happens first. Thus, drivers can release their
device resources irrespective of when userspace closes the corresponding
files.

Drivers using struct file_operations directly retain the existing
semantics.

As an example, I've converted the Nitro Secure Module (NSM) driver to make
use of struct misc_ops.

With the current driver, it's sufficient to open /dev/nsm, unbind the
virtio device and issue NSM_IOCTL_RAW on the open file descriptor to
trigger a use-after-free in nsm_dev_ioctl() when acquiring nsm->lock.

(I reproduced this with KASAN in QEMU both with PCI hot-unplug and sysfs
unbind.)

There are a couple more drivers on hot-pluggable buses that suffer from
similar issues and can be converted subsequently.

Something to bikeshed is the naming of the following structures.

  * struct miscdevice - misc device registration descriptor
  * struct misc_device - misc class device structure
  * struct misc_file - representation of an open misc file
  * struct misc_ops - driver callbacks for misc file operations

The name of the existing struct miscdevice is somewhat misleading. The
actual class device, pointed to by misc->this_device, is reference counted
independently of the driver-owned struct miscdevice and can therefore
outlive struct miscdevice.

It is technically more of a registration descriptor that a driver keeps
alive from misc_register() to misc_deregister(). Thus, a better name would
be struct misc_reg_desc, or just struct misc_registration.

I've kept its name as-is to avoid unnecessary churn, but I'm happy to do a
treewide rename if that is preferred.

This series is also a prerequisite for extending the Rust miscdevice
abstraction to support parent (bus) devices.

The series is based on the latest revocable patches [1].

[1] https://lore.kernel.org/driver-core/20261207033612.161242-1-tzungbi@kernel.org/

Danilo Krummrich (8):
  char: misc: factor out device lookup
  char: misc: introduce a core-owned misc_device
  char: misc: factor out minor cleanup
  um: harddog: preserve errors from run_helper()
  char: misc: synchronize file operations with misc_deregister()
  char: misc: add ioctl support to struct misc_ops
  misc: nsm: synchronize ioctls with driver unbind
  misc: nsm: reset the virtio device on removal

 Documentation/driver-api/misc_devices.rst |   3 +
 arch/um/drivers/harddog_user.c            |   2 +-
 drivers/char/misc.c                       | 438 ++++++++++++++++++----
 drivers/misc/nsm.c                        |  25 +-
 include/linux/miscdevice.h                |  68 ++++
 5 files changed, 444 insertions(+), 92 deletions(-)


base-commit: 5d06c4fafb59def5ebb3bea6fb90d19a1840c9ca
prerequisite-patch-id: d84325fe6f00b895449e910202c3fc70fe081d5e
prerequisite-patch-id: 0a55357debbcbd1406e6d1e933ed0ca8e816f761
-- 
2.56.1

