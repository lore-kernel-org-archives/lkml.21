Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494917;
	b=AzbP6tgB/vXyExBw+O02/+3tP3diLp5awTRyWVuuNDmOWtUzY1ZiDf3kZHFmBXFOtzcV
	 Ckmsmn5m2xDV0g4ztOSztuTkRLvhOTkhBmW9gLYfaLeQrJ8vqDwGItI4126RXDBNqpJXC
	 rNWhHOuaTLoFp3ri97Clrp8XLyBG6nFTx6GVsvav3aimeRhFWaj+N9gFB8WHSNTUqfKZK
	 YrCeOdEIxKu4r91MqN2dYZbgu3X3DBhZgpX3LU6fFq3xGcqYtIMx0ywjoQC/nKyKvnAmG
	 C4GkccF5YX1aCCt+4y73JybE36lGD+5d3RObFhMdqitHNxzIb6SV6xZ5Ai3rAjv3e0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494917;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=KK6dGht11xYJ7A9fhFsNlnLo/5aTyHK+l0NvuDOF/wE=;
	b=MVDkaS/ypuFFEgVfEgB2sJJxr8u8TMEu9fq6i0zqggCOzVn3ScBuL3WStQhSbEyalZbS
	 JI0FzcDwVM6VXk1lIsGU0ElnSXo2NsUVkr4yZFinEzh4f9rHf7VyH9TAuN4Ns0/CFh86D
	 TG5k4EKEoCzAiyJoxubd3bCqR5i7TBO+jsJQA47hYLpAv6H8R4RcQkSY7k7I2F+u7OGmU
	 tIsOIDcAKtMD2fCpfogusnbWVxNC/axMvSRHzG48GHWJ3sS5RgYlFrPIWUJVt2DZRul4z
	 9q0kglapNo+3HjcojbJZSkhxq3ZmAzOOSlHNYvgCFZm7+fn2bfAXJ311/n+K49OWjig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=r4vgYMys;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F16606A696;
	Thu, 17 Dec 2026 08:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9F16606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=r4vgYMys
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=KK6dGht11xYJ7A9fhFsNlnLo/5aTyHK+l0NvuDOF/wE=;
	b=r4vgYMys7ax8C7OrN6NfxIyOwyQNmW9wmvra6F9ytWeLJOX81JVIuheWbF4Zhx+kfK2tWZJ+F
	yNekYn88hGbTSbiQI7GA7d7NuaoTFcLcd+GYY41nJTRJwA+vIwk/EKhIoTtY+4bpWv+A777HFOK
	9Q4R0DzQvoNq7bmDfD9ZUjQ=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jqjzt0mPWzKm4N;
	Thu, 17 Dec 2026 16:06:50 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 6F60540563;
	Thu, 17 Dec 2026 16:08:24 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 16:08:23 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <bp@alien8.de>, <tan.shaopeng@fujitsu.com>,
	<zengheng4@huawei.com>, <jic23@kernel.org>, <tglx@kernel.org>,
	<vikas.shivappa@linux.intel.com>, <will@kernel.org>, <gshan@redhat.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v10 09/10] fs/resctrl: Set up the RMIDs after the CLOSIDs when mounting
Date: Thu, 17 Dec 2026 16:08:15 +0800
Message-ID: <20261217080816.1253135-10-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217080816.1253135-1-ruanjinjie@huawei.com>
References: <20261217080816.1253135-1-ruanjinjie@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk200008.china.huawei.com (7.202.194.74)

Every mount calls setup_rmid_lru_list() before it applies the mount
options and sets up the CLOSIDs. The first mount allocates the RMIDs
there and later mounts reuse them.

On MPAM the counter of an RMID is selected by the CLOSID it was
allocated with, and the CDP state decides which counter a CLOSID
selects. Checking the RMIDs against the CDP state of a mount thus
needs that CDP state and the number of CLOSIDs the mount can
allocate. Neither is known when setup_rmid_lru_list() runs.

Set up the RMIDs after the CLOSIDs, in preparation for putting every
RMID in limbo when a mount changes the CDP state. Nothing in between
uses the RMIDs.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v10:
- Re-add: setup_rmid_lru_list() records the CDP state the RMIDs are handed
  out under, which is only known after the mount applies it.
- Link to v9: https://lore.kernel.org/all/20261210034738.4151622-1-ruanjinjie@huawei.com/
v9:
- Reword: this is preparation, not a fix, and the subject now says what
  it does (Reinette).
- Link to v8: https://lore.kernel.org/all/20261208120853.4042454-9-ruanjinjie@huawei.com/
---
 fs/resctrl/rdtgroup.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 2cca14dcfc2f..235077ced9e0 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -3213,10 +3213,6 @@ static int rdt_get_tree(struct fs_context *fc)
 	cpus_read_lock();
 	mutex_lock(&rdtgroup_mutex);
 
-	ret = setup_rmid_lru_list();
-	if (ret)
-		goto out;
-
 	ret = rdtgroup_setup_root(ctx);
 	if (ret)
 		goto out;
@@ -3233,6 +3229,10 @@ static int rdt_get_tree(struct fs_context *fc)
 	if (ret)
 		goto out_schemata_free;
 
+	ret = setup_rmid_lru_list();
+	if (ret)
+		goto out_closid_exit;
+
 	if (resctrl_arch_mon_capable())
 		flags |= RFTYPE_MON;
 
-- 
2.34.1

