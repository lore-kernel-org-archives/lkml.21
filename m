Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643901;
	b=jrp1++Cb3HIyLiVsbE0vP2e+eLPrhhFvZWwFOs++MJkga9Lls3Vz9XBBoM9P6Ga2jsi4
	 6uTvm6rTp7Pez6GhncGVqZRmsWqCpg5Hz8L63i66Vm13k4tAg9+C3mftFKvshU3Cyfvv8
	 jm6XH0ejLKqOOusZa3tv3N++CTXY/WykoEOhJ1tD7grP1IOVRwsgC3NRWY+g1EWrpy7j7
	 rIOmm9jguONVvDjLGouLEmVjYAA+FtaUodH+KMUzl/jtmjwswR/PatKAGVZtKaycNLVpT
	 ariwOSm4NI4uy+wx4EAqVmC5kKchPvOeEjYOclaen3Ys3R9hE1OqZfuv2BEzwL3L0OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cIFdQMvOOadADhfGGRT4CXI1TL/vPnNpXvypP+doI4g=;
	b=MEobxWRsRZ2wBvbV63bbslf6+/I2karNeKXMfrZBSHP9j4F8h1GquNF+7gTCwx5kk9tM
	 m55mZSOCIex1N7hwJzFoCgIlwgRHvE1Mo32cyxR1S9LryU0IB/K4qdnd6I5hZnR7jpT3k
	 b0QFQ3dhoO6Rea2G2Mbz14vMkWfP8fki0JrglSxY35/hHSU0jbBog47EF0G4NQ/mYl8u2
	 a0oYpFot9T5CqtetMu8XO0lbUq+PuoD7upY6Wma1z47G3iOFbiHguXNvISbfq2EQnd9XM
	 K5NK+BV0vfVyj5qeJp0fW5bpX1FxCD6kFWeB1E2kgrntgX9CTry5AU4Lz+rCGTGO9tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lJX0udZU;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A445E606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A445E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lJX0udZU
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-953962ef897so695536385a.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643900; x=1799248700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cIFdQMvOOadADhfGGRT4CXI1TL/vPnNpXvypP+doI4g=;
        b=lJX0udZUiswC4j/QElqR7D/BRmJJfkGUn23RDs+kdBkdCAMrAeDBjmhCQAuGTAAJX3
         TpsL6kOky2wyqeJncTa6EW6rW+3/33vWqrDajWU5bXFEEUuZk9WhK6CYqK22k1cisMPW
         NM8lvHbUt5Lt4C/trnOIKHymEDKgw5Fr2I3SxOGICai7aFft4Hj1qBCh8P5FDBX76il7
         +WE2TGnF8iHHXZxUpsAyso9Df4tsjZrObpuRtGYP2P9SXbYhw74Yke1ivt/8O01IWWPe
         sEG7xWlBqGXKzWsbdV1caSi7QtAQM9i7MSGVam9fPupOUHw+EZSpvcfTFLieiRjvzywn
         z5MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643900; x=1799248700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cIFdQMvOOadADhfGGRT4CXI1TL/vPnNpXvypP+doI4g=;
        b=YMLZtqdk5fCWaFQnR06Y5FdxvYB6rePvkSZJgV2Z/siYZYF+FcOCEKjSCvSuA5g6UU
         J4kLVq169IRTNpHB79C057UjaDVloSAomWB6qu4MUD6gkD3vC6Vto18mVGfUiMuuCMkG
         bHboZwjzzjR5Q2/KW9bTEEhibL0Ktq+6XsGDqh4UQm5AlSfpSVhebuUnFhuzci68+gNk
         l51FCNtjeEL701/K18cTUcd+qICQX6an8GkTJjn9UHQLu2ZsRXgmHVR0B1FltlfexG7B
         7yr+XMfJinT0ERxDPu/drFN7R7GApzEPG5gS4YewoDNH607FZkjBa6Hdrmk4sRlP9dVj
         LA/g==
X-Forwarded-Encrypted: i=1; AL+hErGGAom8N/JTINBq3MzstmFBE/+RkLL8s86ey7ChaukC69fpY8nTicXfvC5dSBbkK01uiF2wHFMOOg172+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZzXixxwxI4TTJz8Kp9U3dolcICuzm7EqfZ3yLLe3G1voA8piO
	xt3su1jeBcOLm8zExcsiWqmmtRA8pyZcWK22ojYB0vJdFlEttTvKSgmU
X-Gm-Gg: AZFdTZeqFnQi0GKghA66F2jMk4W3S9ZgF87+NgjH4xfWsPYUkvtX0kgzlI5N87rSJ1Y
	REY0vQGwTHlH1T5Qc82/cfy/JFsp4FdCr2flE1gRX93INoOmLBPvkmbiu7z9P9N0pHx1uU+WGyc
	74npl68bxHTblncuF+T1gn2kVFgqtIQNaW9ZkWHiqsbwl4RfUzgzYgEGG42gRO0rfGULgVT26LU
	WDMfrarNkwvVe2iV3oEWC2KCVLJJjASl3Ylbe3fBsvSV0I+MC/Kha9IglaYrYcLwXVu/fa7q5WL
	5PJRsGEKQtogUWd6AZX7Kxc3BirAsOV+SoJC81SZIykTOH7gu9H4iT/5vwHEIekfN+lgYde+Cap
	uGwROeDkVLrTW56LBEKzKKq/dO2Ang2mzkF2UzwRHyhC6J+R7hH6OJE+3LF4QWLOwOheb2Xu8Mm
	D50OsMbcsOoxtMZpLnGcgTVYSSK0M2q98XFuUBRaBsZyl7E56qEjhaH/2L8CrgF+ifgiSMVgYoI
	LljT86CESD9qyWgoua/JYs+uXJPa1kQ941HFpzks55UF4K35urjCvcwt2ECer4qCcP2yjXRgLhP
	lxn2xua+bvjQQ3gu5UHP3Tay4sfQ3vUFR7cuif3LxUx38F0UPk95FDQgxL5wTtm0kcKi25Yoiic
	uIByJ9SePeOklnpoV1j+sJkkPUQwPtgXILQHP9jvDrAiwl0/0yt8LjvuoiQk29Umz92HAR11k
X-Received: by 2002:a05:620a:c41:b0:94f:9842:1cfc with SMTP id af79cd13be357-95627d16173mr4837947485a.8.1798643899531;
        Wed, 30 Dec 2026 07:18:19 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:398d:593f:430:db23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95323cac1a0sm2442645785a.37.2026.12.30.07.18.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 07:18:19 -0800 (PST)
From: "Pengfei Zhang (Xiaomi)" <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH v2 1/3] of: Do not rename the sysfs files of properties
Date: Wed, 30 Dec 2026 10:18:14 -0500
Message-ID: <20261230151816.77175-2-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230151816.77175-1-zhangfeionline@gmail.com>
References: <20261230151816.77175-1-zhangfeionline@gmail.com>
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

The sysfs file of a property gets the name that safe_name() returns:
the name of the property, or "name#1" and so on if the node has
something of that name in sysfs already. Every property keeps a copy of
that name for nothing but the removal of the file.

The files of a node are created before its child nodes are added to
sysfs, so if a property and a child node have the same name, it is the
child node that is renamed. A property is only renamed if it is added
to a node that has a child node of that name already, or if a node has
two properties of the same name.

Create the file with the name of the property, and do not create one
if the name is taken. That is reported with a warning, as the renaming
was. Such a property was "name#1" in /sys/firmware/devicetree and is
not there now; nothing changes for the kernel.

The name is looked up first because sysfs_create_bin_file() dumps the
stack if it is taken, and the WARN() for a failed creation would follow.
A devicetree with such a name should not do that, least of all with
panic_on_warn.

Of the 4369 devicetree sources in the tree, only those of the unittest
have a property with the name of a child node, to test the renaming of
the node.

With the devicetree of an SM8550 phone (3591 nodes, 17351 properties)
the copies of the names took about 280 KiB of kmalloc memory.

safe_name() stays for the nodes.

Suggested-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Pengfei Zhang (Xiaomi) <zhangfeionline@gmail.com>
---
 drivers/of/kobj.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
index 7042d2b9f..42a0356c9 100644
--- a/drivers/of/kobj.c
+++ b/drivers/of/kobj.c
@@ -67,6 +67,7 @@ static const char *safe_name(const struct kobject *kobj, const char *orig_name)
 
 int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 {
+	struct kernfs_node *kn;
 	int rc;
 
 	/* Important: Don't leak passwords */
@@ -78,15 +79,26 @@ int __of_add_property_sysfs(struct device_node *np, struct property *pp)
 	if (!of_kset || !of_node_is_attached(np))
 		return 0;
 
+	/* Without a name there is no file to remove */
+	pp->attr.attr.name = NULL;
+
+	kn = sysfs_get_dirent(np->kobj.sd, pp->name);
+	if (kn) {
+		sysfs_put(kn);
+		pr_warn("%pOF: no sysfs file for property %s, the name is taken\n",
+			np, pp->name);
+		return 0;
+	}
+
 	sysfs_bin_attr_init(&pp->attr);
-	pp->attr.attr.name = safe_name(&np->kobj, pp->name);
-	if (!pp->attr.attr.name)
-		return -ENOMEM;
+	pp->attr.attr.name = pp->name;
 	pp->attr.attr.mode = secure ? 0400 : 0444;
 	pp->attr.size = secure ? 0 : pp->length;
 	pp->attr.read = of_node_property_read;
 
 	rc = sysfs_create_bin_file(&np->kobj, &pp->attr);
+	if (rc)
+		pp->attr.attr.name = NULL;
 	WARN(rc, "error adding attribute %s to node %pOF\n", pp->name, np);
 	return rc;
 }
@@ -96,12 +108,11 @@ void __of_sysfs_remove_bin_file(struct device_node *np, const struct property *p
 	if (!IS_ENABLED(CONFIG_SYSFS))
 		return;
 
-	/* safe_name() failed, there is no file */
+	/* The name was taken or the file could not be created */
 	if (!prop->attr.attr.name)
 		return;
 
 	sysfs_remove_bin_file(&np->kobj, &prop->attr);
-	kfree(prop->attr.attr.name);
 }
 
 void __of_remove_property_sysfs(struct device_node *np, const struct property *prop)
-- 
2.47.3

