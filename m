Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366456;
	b=uwhzUZGgnpsscn2c+pUK02LGzPzCw/ZJqEeG1GS9reHxJw4pCo6v/AqpENqdGL3/1db9
	 Iaes7RQEY5V2gf4P1eR4hzTwi2XRoSK84TNCiXuFm+J9XAoGiMexsSnuHbRlgpw2Cge9I
	 SLMCEFQX0WNVofLODu/2DuOSPZfxu86SBDPfV+HGrjqEPLByvOWLp+3zym6SwIlcoWRuA
	 MPkRljgiim2Qrw0bl5SyM0ti5barH2mqw4E1Tf+dg7pWtTeJ2tlObTF+34T+31OCYq9A1
	 zKNrykOQ4KP08k+01Uk/ygeRwod1+Xl68QvwJmtlQWc+JKzieoVQSzYsJzFz0NnpZyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3nR7wisWLzYmS+jwl01BC1+1iceOm47NFwTZkLUrVsk=;
	b=VfKeLN2S3iY2t2UyHHxkpN6hOxlnkwlyeb7FaGD7AYI1nk1baU4HuLGQqojYq+wsStAy
	 DY5sS4ei0PIETwoc83GxSNSlNP7DLSokA3xILrnzC41VDVFYS0KW2eBA8FAZK3PDSmA+j
	 QoTYmmFp04G0UV8wmJX1Mo5nSaq4EJanCeGF2P4zfWLTKiJVu5GL15Yl0v4/HypQ5qY8+
	 8d6bAjM0jgvpSyZjV9/jFyk0WjgztLhcWWWjpez3UpdsLyRpH1FiepUShrHJhdA2GpoJH
	 Ff7QCE2FxdBOwaszyyIKcObkkt2lpLxqOcIcqARcPniyl0BT311uuIsu/xBNXmwf+iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nd9uH2ce;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE63C606A32E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE63C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nd9uH2ce
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386d1859e1cso953239eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366455; x=1797971255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3nR7wisWLzYmS+jwl01BC1+1iceOm47NFwTZkLUrVsk=;
        b=Nd9uH2ceqLCWU1JwpmXGza2zYP23qKv7UMawsK4q6oVcyF9Tod4oT1n6IrZ49R54lU
         TBQPgGm/AMXgWsX9tD9YcOiNaQfXko6FsCrsKMPor9EP92Zm2KZ/3YZmIDYGt+uUtByJ
         gfp59SkavtddAVgMdPCAy6/3VLPfvO+Cvi42P6ECuqOkDbtGoG5LXfqDTU3KP5MuD+p8
         zBEBrauaIToGwi0392+fNbpKVhiFodcwkh2Uo8LDchZ/w3m00tL/nIiPMCf3Blper2Tz
         EDiwpAbd1myf9WvO9l1BBWQP9D5VULew0QKJTeo2VEPRk8zO4j/CxRbjhbYHXrsQp51v
         gxJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366455; x=1797971255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3nR7wisWLzYmS+jwl01BC1+1iceOm47NFwTZkLUrVsk=;
        b=D45G+H00/SK2nxeXnlKxVeebft5SNp770sMwB4nEKTN89zdEdCw3zVz3e630KGYAIA
         PoC92jb9AOQ9jE5mab3ZrZaBUhdiieqtbuMJ4jdQXB3cyiIpDJ9XB25KBvT5mNbro820
         +Ecx11eg2DMN6rsRO3LjW64ZMeGWcHFdYCyoacP7b9FWf71tDfcrCgL3t5Z7SoIsmpgF
         WcHGWYIYHOtTt5rXmRB5jeI5FLuoUq7IP2IZlApH6W7832gJ014NCYVE2DGffob8l4Ns
         L17vlfOEMtw1nDbQDMN04iOXFpV0LIkrV2acjigWSy6YgAG0LjCeSixL7f5Jlyr1wxVL
         eqfQ==
X-Forwarded-Encrypted: i=1; AL+hErEIMsBg8iWO3nFcphFdEwmCgSxhTicHZJ8hEwmChlUFLwb8pTSHrK9Q7guNFc4dF85/EyZ8XAu9CXtdyJQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8RsEphdcMpFyRzkbt4t11Cd7d6Dy+LABDUfRu48+6Cz1dZVHF
	BWmMCaIIORwZztoOiIgEtoYMxT5/UHRG2nqmrmENsHbIJura4XA2+1+ufNiYOP2M
X-Gm-Gg: AZFdTZfXh80HAk+xKgSJOhAdKl1zWTCcybfB4J+drRKr4TIDvGk+UIVmZ9xX/AftywL
	EpnIKAA1SJzZQpT7ks3ki3sf+bybchLG7vLX7h6PnX5hQ0Had0w5xrPhW6uC/f9Lt21BRb0eZsu
	rkDgkzxNr92uO4S3vxcZi1rLQcJ4otLWkktbDzKQSMezOsEKF5kQG7ShaUEDafSa25220M5I2LP
	L0qoKALlKHbGTWJN6ZnRTgcuOse0MnP2HIMBv9VqirjeyofcdJ2VUBqh8NndeTUXuK2Pc2whoaP
	52b+k+HehnrQhKwF+vSwKXT1ZJsY1dr/728KWBHiyLeVw1JRQAjqyBa9DhqcrJK4JZ1xjZ4H1rz
	10jdtz4HkBNw7Sl1APC21jthQ/B2YoDJqIvsxELqYpfeI9rwK5a4cR2fhMlyVNMWdZljs/i4Jjg
	YrDHvs8rcq/WMlWCDqpWjUHGUGThamkqEOJqVOULf2IWqmzb0ZMvnu1zPV5032W3CdJubLK5o9g
	p5TbmbcyTvn7pnv+xcm628TtOAXZiH/8xnKwz1iW0oywqhxpXEutD5aCfoikzKG+NkuUU/lLbG4
	3WxpkuE4Q346KIi1dGg6daOD1BdaeCUFDxFITJwxDFyX4NsRAIILPlyVRQ==
X-Received: by 2002:a05:7300:220f:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38a53f8d351mr891430eec.4.1797366454661;
        Tue, 15 Dec 2026 12:27:34 -0800 (PST)
Received: from cachybull ([2806:267:6409:13ca:7981:528e:5d0d:27ba])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm7395183eec.13.2026.12.15.12.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:27:34 -0800 (PST)
From: Cesar Cibrian <cesarcibrian.ai@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Daniel Scally <djrscally@gmail.com>,
	mfd@lists.linux.dev,
	driver-core@lists.linux.dev,
	linux-i2c@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] mfd: core: Remove software node after unregistering platform device
Date: Tue, 15 Dec 2026 12:27:13 -0800
Message-ID: <20261215202713.162354-1-cesarcibrian.ai@gmail.com>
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

mfd_add_device() attaches cell->swnode before calling
platform_device_add(), but mfd_remove_devices_fn() calls
device_remove_software_node() before platform_device_unregister().

If the child driver propagates dev_fwnode() to a sub-device (for
example, i2c-designware sharing its fwnode with the i2c_adapter
device on Intel LPSS), removing the software node first clears
fwnode->secondary while the sub-device is still registered. When
platform_device_unregister() subsequently tears down the child,
software_node_notify_remove() sees dev_to_swnode() == NULL on the
sub-device and skips cleanup, leaking a swnode reference and
leaving a stale sysfs symlink that triggers a warning on rebind:

sysfs: cannot create duplicate filename '/kernel/software_nodes/node0/i2c-0'

Move device_remove_software_node() after platform_device_unregister()
so the secondary software node link stays intact until the child
driver and any sub-devices have been torn down, while still detaching
cell->swnode synchronously before mfd_remove_devices() returns rather
than deferring to platform_device_release().

With DEV_FLAG_SWNODE_ADDED, set_primary_fwnode(dev, NULL) called from
acpi_unbind_one() moves the secondary node attached by this device
onto dev->fwnode and clears the shared fn->secondary, so the
subsequent device_remove_software_node() drops the reference taken in
mfd_add_device(). Without ACPI, dev->fwnode is not detached on unbind,
so device_remove_software_node() clears the secondary node directly.

Fixes: 42e59982917a ("mfd: core: Add support for software nodes")
Signed-off-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Note on dependency and merge path:
This change strictly depends on "driver core: swnode: only release
owned secondary software nodes" from Dmitry Torokhov's series [1];
without it, reordering leaves a shared ACPI primary node with a
dangling fn->secondary (use-after-free on rebind). Danilo offered to
take this patch through the driver-core tree on top of Dmitry's series
if Lee is fine with providing an Acked-by [2].

Changes in v3:
- Moved the dependency note out of the commit message to below '---'
  as requested by Andy and Lee.
- Collected Reviewed-by tags from Andy Shevchenko and Bartosz
  Golaszewski.

Changes in v2:
- Rebased on top of Dmitry Torokhov's series "driver core: swnode: fix
  release with shared primary fwnode" [1], which tracks secondary
  software node ownership via DEV_FLAG_SWNODE_ADDED and handles
  detaching shared primary fwnodes automatically in set_primary_fwnode().
- Dropped the shared_fwnode / set_secondary_fwnode(dev->parent, NULL)
  workaround from v1, which leaked cell->swnode on non-ACPI shared
  primary fwnodes.
- Documented why the reorder is safe with DEV_FLAG_SWNODE_ADDED in the
  commit message and added an inline comment in mfd_remove_devices_fn().
- Tested on Lenovo IdeaPad Slim 5 16IRL8 (Intel LPSS / i2c-designware,
  ELAN06FA:00 touchpad: 10 intel-lpss + 3 i2c_designware unbind/bind
  cycles) and KUnit (platform-device-swnode, property-entry,
  software-node-links).

v2: https://lore.kernel.org/r/20261206005755.27703-1-cesarcibrian.ai@gmail.com
v1: https://lore.kernel.org/r/20261204181605.22364-1-cesarcibrian.ai@gmail.com
[1] https://lore.kernel.org/r/20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com
[2] https://lore.kernel.org/r/DND6CYGDKSSC.1ZXTPX17DK3GF@kernel.org

 drivers/mfd/mfd-core.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/mfd/mfd-core.c b/drivers/mfd/mfd-core.c
index 16ad4fd26..c425efce7 100644
--- a/drivers/mfd/mfd-core.c
+++ b/drivers/mfd/mfd-core.c
@@ -368,9 +368,6 @@ static int mfd_remove_devices_fn(struct device *dev, void *data)
 	if (level && cell->level > *level)
 		return 0;
 
-	if (cell->swnode)
-		device_remove_software_node(&pdev->dev);
-
 	scoped_guard(mutex, &mfd_of_node_mutex) {
 		list_for_each_entry_safe(of_entry, tmp, &mfd_of_node_list, list)
 			if (of_entry->dev == &pdev->dev) {
@@ -383,6 +380,14 @@ static int mfd_remove_devices_fn(struct device *dev, void *data)
 					       cell->num_parent_supplies);
 
 	platform_device_unregister(pdev);
+
+	/*
+	 * Sub-devices may share our fwnode; drop the software node only after
+	 * they are gone (device_for_each_child_reverse() holds a ref on dev).
+	 */
+	if (cell->swnode)
+		device_remove_software_node(&pdev->dev);
+
 	return 0;
 }
 

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
prerequisite-patch-id: ed0efd312ca226c19c3c6916586712f824a1b169
prerequisite-patch-id: 81bc64d09d9fff08f990ad2644078b100f3ee30d
prerequisite-patch-id: 411121a99a0e343557184b4b20615ca0b5ceab02
-- 
2.56.1

