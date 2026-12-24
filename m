Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085660;
	b=452d13IEaM+rS11qYQI+YLe3uXBTztIce2uUzyVw1d7rW1PmvRJWqHLjR7y4ZnFUCOVc
	 t7v0/z458gxMdRXfoirjoVQSfo76FZDAon8iWTwIloZ8V1XVYWrAB47aFwwBxkQGvzRs3
	 xxOPq3ylyG4DvUzKLkSbiVLdJ7dr5byPJ48R7Rz0I6xoIY98k6q7Kd/7E3AXCPmLzRmin
	 ILyABs5hGQPzr5fxDe2yeTwA3z31OqeV6YvvZiFQt1WbcpXbZw6XGAiupAUvmmZPV12UJ
	 /xeOhq6bIyYmIU4hDHkk+x2LsJD8UsmO3sr1jsf0cbFRUfm7SI8sll3BO5vPAJ4wKfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YlZecBU0g/2ZZRc5RjFAteXCmUhAHUph7RLvuorM94s=;
	b=LXA428P3qqE+E1ZhxXaQn21tW2/CRwbXIb6StI547pncGe9pGSH7E270TQE3deWykKMb
	 yqS52IkJd85BKmtqaVeR4H7oZaSMhFKULDqjkG1030P3se/Rkq3XDj9l5WT99YoCQHapw
	 LENQZ4r49zQKXBJeOQpwiysvgcKmq9scZVgQdvKxaRigVvd1FmlTAR3QymupW66/m6xHr
	 VR5SC9ZJ9CiD0UvEmbrnr2PjFItkT9uGEJGUvtDqgm/x/oV4K6qHr3hw093PiEgJ9JoZY
	 Qu2kKJjcSzswWgX43OpKl7GczxGWTwtS+CWfmvmLyDN5MS9BmMnyiIVJVnCWrsstUBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=OFM+91mO;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3C1606A692
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A3C1606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=OFM+91mO
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d01d7e090so1772014eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085659; x=1798690459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YlZecBU0g/2ZZRc5RjFAteXCmUhAHUph7RLvuorM94s=;
        b=OFM+91mOCQzpuXGcjiOGPf0/2h89XctetocaA6bT0pGU2K6drPayKACYitbdJITuFH
         GYppM1tI6swBpgTVXeeeqh/sPV9wWiY7Fm2qnW2BUFvy6kg3NTNbZ7lCMEM0jQFI18lY
         wUDPd+O75xjHSrtxD1mKVdJtQuCsCbHbfnCPkg9MjJZ02CaEG3e/FWdMq/zeKI7QjjAR
         UoHBIW+BBjTdyNMxR5/l3hOzKCTnoAhe8A/aS3wRlrU+92MxXIHblGRE3z10MP8t8Qr7
         08edsLOozfu6tErPSwHRlx21kktadqDntiH/Nvo6smnTYmNmSTUgWHUeu29K4JlZWZe6
         piEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085659; x=1798690459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YlZecBU0g/2ZZRc5RjFAteXCmUhAHUph7RLvuorM94s=;
        b=ecXqlae5b/ZJuPRtYT4YT8n8mjDwIIbGW8mIw9bFjcKLfrlug87aCVv+B3nlkiRKBy
         5xDgx63jLqZFkyCKIYRFFnWQqfJXaJLLhA04TGqPxfNQ/K+nCCRYQ1Fy/Lg+OYI3bCXC
         xWMd9aJgqWst2DCntKXh/zjLn7v9fn+qw//ENFX8DE28+lVSxmrn3mPpWDo/EkPOyK5B
         QWpKJjqKzHFQnvY5wAdwakjqpocOW+j67D8N1d23LRLubQeNBWrjhnISBiyk/kio88yK
         RSlLJyPQD/Txxi6WY+G/RYnvQGszT/0v5D5VLqez0D3YJb0xNuQpMqMj7wUGlifu1vhn
         g/aQ==
X-Forwarded-Encrypted: i=1; AL+hErEY3D6iRvDu6ldmzXA0Sy5dc9R/Gdxa6pEqRSHeLfkhEbVdmXVthjMmxPoWlT06T5XDN36ZOJ3pAe14EHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3QCzmHE/bIJ+67y52frotpSGIDcLSrOaf5Vhfo9sIz73seTP/
	5sSigcHKixlrVzHxKxAbRrE6yv6DtZTlWmPAoW7dx/ejYrfrVyHmm+nfhAfKuWTAqfU=
X-Gm-Gg: AZFdTZegJDjeiAPXd5JJQvLBnMRyVvGRUiiP9G/9607qfxdSgkWdVTU5nXS3ZdWY2VQ
	t/Gu9QA9o61WP8TNI1tYzxL+4LTippRcYthrz7Eq/9qIxP7dSCv3Lo33jFQS9BrNZbqflRVrwHv
	7Kf8S3oqgcELmgHiZyu+iv3H/su5mytAyUnbI7LIKhTWlbgwD/LU2ppsjW4P5u4bKe0csfl/qP9
	dEoFxseJxnfl+9LvgLceHYv9asmhZBE9a8L4LsP6XPg4EZBBQglpobdyHuxZ20x3Tq1iV6PP2Av
	EXjee8lGMuvd+NMj5M8xAyuSagpxZU3525UQS+NbeDPbin415MIkOD66/oLrMuUHvddt1QVqGFs
	F101X/19/rjE3tZUD1v8QPdTbeZa5ZP4PuPKSGENWJyx2UZb3M1TvW1czO3tqiObsIkAmMVIrr9
	rFG9YIKFDkNdlpZPCQF1pffj+NfcXOKAd3iWdEo/RiXCiff84Zd71mgQgUmfHEVv+EI5glRH3F+
	fBx5zksaCQ2aRX2oGEWSa26Qup/ul11PezmadEF/IVjq2wesyYBKgRiKbnCpl7rpJ+JPrlovgah
	hKzuYfXJQuZkNlRqPNMxNf8Ubsr2/FJu7Uaji8Xs0/ADEppD6rO2I1mWgoAwgqVCvjSu3GdkLXK
	BwOs=
X-Received: by 2002:a05:7300:56a8:b0:38a:a7b2:5ee5 with SMTP id 5a478bee46e88-38ad4a6ed1dmr9862213eec.6.1798085659223;
        Wed, 23 Dec 2026 20:14:19 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:18 -0800 (PST)
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Dhaval Giani <dgiani@purestorage.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Mohamed Khalfella <mkhalfella@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Hannes Reinecke <hare@suse.de>
Subject: [PATCH v8 06/17] nvme: Rapid Path Failure Recovery read controller identify fields
Date: Wed, 23 Dec 2026 21:12:53 -0700
Message-ID: <20261224041350.4091690-7-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224041350.4091690-1-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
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

TP8028 Rapid Path Failure Recovery added new fields to controller
identify response. Read CIU (Controller Instance Uniquifier),
CIRN (Controller Instance Random Number), and CCRL (Cross-Controller
Reset Limit) from controller identify response. Expose CIU and CIRN
as sysfs attributes.

Together with CNTLID, CIU and CIRN identify the current instance of the
controller. A controller that is reset gets new values. Exporting them
lets a user tell controller instances apart, correlate an entry in the
CCR log page (which reports ICID and CIU) with a specific controller,
and issue a CCR command by hand when debugging. The values are cached
from the last Identify, so they are also available when the controller
can no longer process admin commands.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@suse.de>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
---
 Documentation/ABI/stable/sysfs-nvme | 11 +++++++++++
 drivers/nvme/host/core.c            |  4 ++++
 drivers/nvme/host/nvme.h            |  3 +++
 drivers/nvme/host/sysfs.c           | 22 ++++++++++++++++++++++
 4 files changed, 40 insertions(+)

diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stable/sysfs-nvme
index 7dec65e306e7..00073fe2f522 100644
--- a/Documentation/ABI/stable/sysfs-nvme
+++ b/Documentation/ABI/stable/sysfs-nvme
@@ -9,6 +9,17 @@ Description:
 		of the NVMe controller, as reported in the Identify
 		Controller data structure.
 
+What:		/sys/class/nvme/nvmeX/cirn
+What:		/sys/class/nvme/nvmeX/ciu
+Date:		October 2026
+KernelVersion:	7.5
+Contact:	Mohamed Khalfella <mkhalfella@purestorage.com>
+Description:
+		Shows CIRN (Controller Instance Random Number) and CIU
+		(Controller Instance Uniquifier) of the current instance
+		of the NVMe controller as reported by Identify Controller
+		data structure.
+
 What:		/sys/class/nvme/nvmeX/cntlid
 Date:		February 2016
 KernelVersion:	4.6
diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 5296f9a118ce..01f11d2ff142 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -3738,6 +3738,10 @@ static int nvme_init_identify(struct nvme_ctrl *ctrl)
 	ctrl->crdt[1] = le16_to_cpu(id->crdt2);
 	ctrl->crdt[2] = le16_to_cpu(id->crdt3);
 
+	ctrl->ciu = id->ciu;
+	ctrl->cirn = le64_to_cpu(id->cirn);
+	ctrl->ccrl = id->ccrl;
+
 	ctrl->oacs = le16_to_cpu(id->oacs);
 	ctrl->oncs = le16_to_cpu(id->oncs);
 	ctrl->mtfa = le16_to_cpu(id->mtfa);
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 480e1aebd6d7..96d1762af41d 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -431,11 +431,14 @@ struct nvme_ctrl {
 	u16 crdt[3];
 	u16 oncs;
 	u8 dmrl;
+	u8 ciu;
 	u32 dmrsl;
+	u64 cirn;
 	u16 oacs;
 	u16 sqsize;
 	u32 max_namespaces;
 	atomic_t abort_limit;
+	u8 ccrl;
 	u8 vwc;
 	u32 vs;
 	u32 sgls;
diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 65850d38337a..bf2ed0b82baf 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -491,6 +491,26 @@ nvme_show_int_function(queue_count);
 nvme_show_int_function(sqsize);
 nvme_show_int_function(kato);
 
+static ssize_t nvme_sysfs_ciu_show(struct device *dev,
+				   struct device_attribute *attr,
+				   char *buf)
+{
+	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
+
+	return sysfs_emit(buf, "%02x\n", ctrl->ciu);
+}
+static DEVICE_ATTR(ciu, S_IRUSR, nvme_sysfs_ciu_show, NULL);
+
+static ssize_t nvme_sysfs_cirn_show(struct device *dev,
+				    struct device_attribute *attr,
+				    char *buf)
+{
+	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
+
+	return sysfs_emit(buf, "%016llx\n", ctrl->cirn);
+}
+static DEVICE_ATTR(cirn, S_IRUSR, nvme_sysfs_cirn_show, NULL);
+
 static ssize_t nvme_sysfs_delete(struct device *dev,
 				struct device_attribute *attr, const char *buf,
 				size_t count)
@@ -950,6 +970,8 @@ static struct attribute *nvme_dev_attrs[] = {
 	&dev_attr_numa_node.attr,
 	&dev_attr_queue_count.attr,
 	&dev_attr_sqsize.attr,
+	&dev_attr_ciu.attr,
+	&dev_attr_cirn.attr,
 	&dev_attr_hostnqn.attr,
 	&dev_attr_hostid.attr,
 	&dev_attr_ctrl_loss_tmo.attr,
-- 
2.56.1

