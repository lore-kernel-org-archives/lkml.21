Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385902;
	b=VWEwENCr3fbdzQi0QVW6kpgG3uGiqs8TvUhMRmZ+EvBSNYWNE9s/yrs2eQEss9UZESwR
	 09inP1q0vNGd9KIIP+gh+LNeFt1IvYOrjiOj7erApcW8pTl+glR8JwShvYcRrRhMrB5W8
	 vfkzDB9vG889qfzIopDpus3FyW6E66wY9b5Zs9k4QBPY62SewJYN7WgCV5dw7hON5gb7M
	 KU5RCgFjrOfNkC3z1MX/CFLKmx8bDDMjBDPfyIf4RaA7UaLpZrabodFhiVKy6CKKXRZ3F
	 hy6GqbwpBKk0zifAi4yBC77VKYsl0D3wvCvzM4ozzvI758APQREzjPJOPEaGem7ca/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385902;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lBnOogeysX89zYe601QYcYIDdMFcCKvtfWsS8JY8Kto=;
	b=kw2GTkiRcBLnVX6TjvOjIv5kbAvNWzMPE46EWq13CevfL38E7EL0do4MsVQP2w6sLd9v
	 8wcn2pXGjR4gAyzYrd6/AN4hey4e6IPLeHGnS3D8HsIfmx+8ZJuf8ZT7daap8+aTL/M7p
	 IKCPCWN6i2UpHCuo3MJNUEK9CCqwhCXCxznmDgDtxaP2PAlitXPOxAVrzqk97CUuwLYEn
	 1fM32isqaOGgdKtBLwQIKqMe6bX9MLlnk96PZPGUpQSEeRL5fB0MaSJPkSL7i5fVrXvE8
	 uGs9qbZoWj8qOudLJDVX5nrAVGuO3HRWQhPwKI1w+QhOsnT87YiVL/qPRXvK5GG8cag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K8UKLPU7;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEB2606A31D;
	Wed, 16 Dec 2026 01:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DEB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K8UKLPU7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797385902; x=1828921902;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=lBnOogeysX89zYe601QYcYIDdMFcCKvtfWsS8JY8Kto=;
  b=K8UKLPU7b+LnvqY19nEY7z8gAZ9+Hv9HUzRQ3ZwqmFlQeD/uN238jZyw
   JhaQ6Sq6Ja/EnYbJbKGXk15OivZcmDyWYJgsl+exCiUuqu9+5nlTTHjCS
   /ttHwhPvIUZVIUjNw3jQ8VnZYAaWZNkpomszYX1XILWpgE3UAlQpvT3Ki
   qt0yv5sBOE7bV+XcN8/5xlPskGhw6lN+16y1Moo+JoYxx+AodjiQ+GLla
   Im+/8kKvr1MzqhfXwLoqKLaRm5d7OjRA4ZrzqS6zsoultYr4IH/l31lpb
   QsAQOLS29fakjWfqlqgxaKzfFdj3jBDexkW3R1JXPBxopL0juaCRA6+m6
   Q==;
X-CSE-ConnectionGUID: bJxrWLMiRqGerbP7Hd0d6A==
X-CSE-MsgGUID: Oh9Alg3PRjKBzf22Ctg+8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6351115"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6351115"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:51:41 -0800
X-CSE-ConnectionGUID: ILwKXvQnSjC9o9r4N4Bs5Q==
X-CSE-MsgGUID: Quve1kCaTgqPtcOsffakmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17398780"
Received: from emr-371.sh.intel.com ([10.112.106.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:51:38 -0800
From: Baoli Zhang <baoli.zhang@linux.intel.com>
To: netdev@vger.kernel.org
Cc: jv@jvosburgh.net,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	jamie.iles@oss.qualcomm.com,
	linux-kernel@vger.kernel.org,
	baoli.zhang@linux.intel.com,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Simon Horman <horms@kernel.org>,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: [PATCH net v3] bonding: fix use-after-free in slave_kobj_release()
Date: Wed, 16 Dec 2026 09:51:33 +0800
Message-ID: <20261216015133.1142601-1-baoli.zhang@linux.intel.com>
X-Mailer: git-send-email 2.43.0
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

slave_kobj_release() dereferences slave->bond to check for 802.3ad mode
before freeing ad_info. The slave kobject's parent is the slave device,
not the bond, so the bond may already be gone when the release runs.

Normally the last reference is put while the bond is still alive, but
with CONFIG_DEBUG_KOBJECT_RELEASE the release is deferred and the bond
can be freed first:

  BUG: KASAN: slab-use-after-free in slave_kobj_release+0xe8/0x100 [bonding]
  Read of size 4 at addr ffff888112c99118 by task kworker/9:1/60681
  Workqueue: events kobject_delayed_cleanup
  ...
  Freed by task 60681:
   kvfree+0x31/0x40
   netdev_release+0x8b/0xc0
   device_release+0xdf/0x2a0
   kobject_delayed_cleanup+0x148/0x520

ad_info is only allocated in 802.3ad mode and is NULL otherwise, since
the slave is allocated with kzalloc(), and the mode cannot be changed
while the bond has slaves. Drop the mode check and free ad_info
unconditionally.

Fixes: b9ad3e9f5a7a ("bonding: wait for sysfs kobject destruction before freeing struct slave")
Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Simon Horman <horms@kernel.org>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
v3:
  - Drop the comment above kfree() (Greg)
  - Collect Reviewed-by from Hangbin Liu
v2: https://lore.kernel.org/netdev/20261211003302.3934147-1-baoli.zhang@linux.intel.com/
  - Collect Reviewed-by tags from Jiayuan Chen and Simon Horman
  - Cc Greg Kroah-Hartman, who reviewed the commit named in Fixes
  - No code change
v1: https://lore.kernel.org/netdev/20261120130814.2131659-1-baoli.zhang@linux.intel.com/

 drivers/net/bonding/bond_main.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 042d7c75548fa..a02d9c8218c22 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1732,11 +1732,9 @@ static void bond_upper_dev_unlink(struct bonding *bond, struct slave *slave)
 static void slave_kobj_release(struct kobject *kobj)
 {
 	struct slave *slave = to_slave(kobj);
-	struct bonding *bond = bond_get_bond_by_slave(slave);
 
 	cancel_delayed_work_sync(&slave->notify_work);
-	if (BOND_MODE(bond) == BOND_MODE_8023AD)
-		kfree(SLAVE_AD_INFO(slave));
+	kfree(SLAVE_AD_INFO(slave));
 
 	kfree(slave);
 }
-- 
2.43.0

