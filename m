Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874470;
	b=xEt/6F9dp7N6X8YL2HoyiK3klcnfFZ+rUqQYDTYG+GWLBDTFVJKcDrcZ1oJHTpzmdOpU
	 SIyyMeo6uhfnBtLwKmYVmHXwDld9fZiNCGMeqH20yjtQFqypzXfwzLy3um5udAGktFOuG
	 +D3pBLimMwad2HwuYFj+0iSOGKDjJUE2ogO1rJIMzAHAIqpvLuZK5Zu8oXZlp/agIiEki
	 1ESx17Jqh9rYtyvfCbm4x86yc5Vhad9+wI4rPXTW6ZVN0CsJeCPKBrIEvdqB28pZv/2xz
	 7GXhFqjid+AUbRBrOKGvkLhZxcXKzvZtUEJtqonGXpfWeyLAUzYEGD/QBmH6crAFqCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874470;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=8s1c+mpKhNQQhYWqfPif/OuRChKZRkY1L3bkJIo2bgQ=;
	b=y/SJp57Mdp3EEnrjlT6jkvspktOW3ocxeAChW8xMC46q/osp6FfUHaPt6XOGZHGH0qSy
	 yLXYyDM7U+TRK6AVsV0my3Wtsv3KUkk335OUBrP5bxa3YlUq/dUU/9sxpx0N/puAqRoP1
	 PjSkhcBpSsQ1qhSn7tiIR+sf55dwn4RoszEnuinKSugoxGXt7R9v55tVRKo8cuFmWbQpr
	 xOE6emtWKB4NuNCzog8OWiB4U9ZP2SiCC7k0qF3RrvTYBril8jwicMJwpKZ8ggoNNjJFR
	 4LtQ6FUq7Uc9tvGaEOedh8ENwIWeySVxNi/o8GMCLpSd0s8B++fNp8rUpMwlyjcuxKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QVPY7qaN;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DAF606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 07:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QVPY7qaN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=8s
	1c+mpKhNQQhYWqfPif/OuRChKZRkY1L3bkJIo2bgQ=; b=QVPY7qaNg6pDM8yFaj
	DintlNexNWdXRP6UWrPkwUrKo6dRVs+IR68TzEEQj3s9xwrb/QwgvzSJ56UgOHHU
	B7txw+DSa52blUYEo3iuQ2gwiT9fBRDiJ0J81GCMZB2jfPyyn7AYEt7hno9Q4aZN
	FEx0ikB8ZKwPTcPon6M49DM8M=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDnj09OpThrDdHQSg--.57491S2;
	Sat, 02 Jan 2027 15:20:47 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: krzk@kernel.org
Cc: gregkh@linuxfoundation.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] w1: use sysfs_emit_at() in w1_master_attribute_show_slaves()
Date: Sat,  2 Jan 2027 15:20:45 +0800
Message-ID: <20270102072045.3208424-1-junlin_0118@163.com>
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
X-CM-TRANSID:_____wDnj09OpThrDdHQSg--.57491S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAF1rtr1xCw4UZFy5CFyrtFb_yoW5XryxpF
	W5K3yYkr4xXr4xArW7G3W29a9Y93y8G345trs3Kw1SkrW7JFZxKFyUtFWIqryakrs5C3yj
	9F4kKws8uFWUCr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jwHUhUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC3BBm+Ws4pVCZygAA3m

w1_master_attribute_show_slaves() still uses open-coded snprintf()
pointer arithmetic with a signed remaining length c initialized to
PAGE_SIZE, while the other w1_master_attribute_show_*() helpers in
drivers/w1/w1.c already use sysfs_emit().

If more than 255 slave entries are registered via w1_master_add (which
does not check max_slave_count), c becomes negative and passes a large
size_t to snprintf(). vsnprintf() rejects size > INT_MAX with
WARN_ON_ONCE() and returns 0, so no out-of-bounds write occurs, though
sysfs_kf_seq_show() also warns on the returned count.

Convert w1_master_attribute_show_slaves() to sysfs_emit_at() and
sysfs_emit(), stopping once the sysfs page is full, and simplify the
list walk to list_for_each_entry().

Found by LLM-assisted static analysis.
Tested in x86_64 QEMU (KASAN + lockdep) as root by writing 260 entries
to w1_master_add and reading w1_master_slaves (vsnprintf and sysfs
WARNs before vs. 0 warnings after).

Signed-off-by: Junlin Li <junlin_0118@163.com>
---
v1 -> v2:
- Drop Fixes and Cc: stable; trigger requires root via w1_master_add
  (256+ physical 1-Wire devices are unrealistic) and vsnprintf() blocks
  the negative size with WARN_ON_ONCE() without memory corruption.
- Clarify the commit message accordingly as a sysfs_emit_at() cleanup.
v1: https://lore.kernel.org/r/20270101140402.3171297-1-junlin_0118@163.com

 drivers/w1/w1.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/w1/w1.c b/drivers/w1/w1.c
index c16946642789..8ffcf3148c4c 100644
--- a/drivers/w1/w1.c
+++ b/drivers/w1/w1.c
@@ -359,23 +359,22 @@ static ssize_t w1_master_attribute_show_slaves(struct device *dev,
 	struct device_attribute *attr, char *buf)
 {
 	struct w1_master *md = dev_to_w1_master(dev);
-	int c = PAGE_SIZE;
-	struct list_head *ent, *n;
-	struct w1_slave *sl = NULL;
+	struct w1_slave *sl;
+	int len = 0;
 
 	mutex_lock(&md->list_mutex);
 
-	list_for_each_safe(ent, n, &md->slist) {
-		sl = list_entry(ent, struct w1_slave, w1_slave_entry);
-
-		c -= snprintf(buf + PAGE_SIZE - c, c, "%s\n", sl->name);
+	list_for_each_entry(sl, &md->slist, w1_slave_entry) {
+		len += sysfs_emit_at(buf, len, "%s\n", sl->name);
+		if (len >= PAGE_SIZE - 1)
+			break;
 	}
-	if (!sl)
-		c -= snprintf(buf + PAGE_SIZE - c, c, "not found.\n");
+	if (!len)
+		len = sysfs_emit(buf, "not found.\n");
 
 	mutex_unlock(&md->list_mutex);
 
-	return PAGE_SIZE - c;
+	return len;
 }
 
 static ssize_t w1_master_attribute_show_add(struct device *dev,

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.54.0 (Apple Git-157)

