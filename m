Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590654;
	b=49tRTh+GfGHsZiCoBuv6Mlj7oSktZtC6fZQvw2r0l90ULmHOSr5dsMVfRXGruzk00h8I
	 F4RJXdTRN8n3agxtypBYv5gkZPJE2TMyNy2R5j+b9cCmbQe+I0Xe0YisfOdC0JEKKZ6FS
	 lj/WmjOafDhyNFU9cLDfIDcbLMNlz3oSMrBnahmmmpO6bLIlZn9mdmMqHx1dRiibyymHd
	 Cje80cx3EWyQWQmBLVEyVmVGwyIrnPPJ4Q/payXWNbkn0OaOd0LHTeFMXkTw2wQXSH2eH
	 6lpcUvwWF77yiUGxGc0OWi5+qfdVpEUdmG9OOAFzrTuVB73iE48hF0OPAPfA5SNrMPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
	b=at12mVVeVpz83YyhQiR6Qxf/Z2NdeGeF5dtdtHmAMe4bF6l/zmrAYk65zJkUOT4lt+Ra
	 U1zxQ6yuyHieXeubXwSKS2bjPWOtFAImehxO7PgeGxXDDXt3cAXdwhCYXlCDKH/Me0W6S
	 oeyQFVK6oWnygiX94sXOye8rJox3SZMQ2ZGe9FXaCA6JQ2opTk2paPq82TaxqYcAHLs3x
	 4dNWoLaI7IYkoR7BN45J0at0CFQ+plRzCzpxNhds/oyw4Da48nyimovYR7IkraNmsoxde
	 SVNb58IBLTEnWqCOS39mY+0ra7dXCC5M5spe/Lb8cDay23slPjzyaLS3m0tH4qPE/jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFFxBuwf;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384AC60A3818
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 384AC60A3818
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFFxBuwf
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-38753d0732aso454969eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590653; x=1798195453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=oFFxBuwfffRcK8NGR2C9pYHwfSL/uAzAwPI73UEtdZvcWuQUuBBI4cfFIy+lS0sxUS
         Ih4p5m+X2qnpS246moHOBmN3P25V/i9qanhRr6ifjALYHMIVIury6G8dz9VG/a8UTE5y
         w2cylheOTx+pzP84ILzV0NGcXj/y4n4+R/amil8Z9SCV5pZSrE3GJMotkIjMj0+sj7zr
         nIU4In6KvKWczTJ4VhUmHaI90npfZo0wd2G9fH/1d5bpk3vkwk48ZegUMKhgp6WkWme5
         53dhIeUxsf3yiOLh4RlIQsH7joVNQsOpCuSY0jyD1dYfJ1TlSgU07HvAsyChdJYgbIRw
         VjlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590653; x=1798195453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=d01dXiLVAN8rWB5EYfU7qconx/IdIp2fbih0PP9pZD7LrMp5Q4P7bKiVW1SLgRIKvp
         yRoDudCUVixitQE4zQRJ+A+p6S91Ry5/yMxPRAsa8Etw3MPOHevE/l3ps/wmvgFSPtRV
         54wdzr8San/1ojFZlP5RusL83bBL9/dT4eAwZn39Kdfg5H09CDBSIWU+SgwkEvW0nftl
         hsCDFKqpxUGiylavXwCHSeE46BfZIERML19iocTsK5/mVWNCfE4K8afTDw+wsomxaZRb
         kie7qiGIpCCdmQcz1tAqkDgVQkzStp5T0Ow7RDQl3khOg+OJ95ooEYOSZExN6pJFVvkp
         883w==
X-Forwarded-Encrypted: i=1; AL+hErHcnb7qzw7bXRIJtXsQCQwDQwnWW4CF8fn5+Q8QfRdJGI0Vh/X+y7VJTFn8ERFGBSYVd1wAS+s6dwIjmYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uESU+e7J1jJYmAZyHIr4nLxpcm4oldFHPqTSHpWL1V76mxeam+O
	6GlWSlAInhr0MzlKOrYnWD+R/dfCU7vK0q/RBx5o0PrEQJeWvsLaVPug
X-Gm-Gg: AZFdTZfcffwI/dAOy0CUr4tZbFEmi7KeKndYiurFLAq1y3RlZy5G3XIsooSMphC+5un
	6D3vWg5gMsgh3vc/58D9jegZEhQhm8wOpm7WU1clrsQMw1AjLJIwf63yOaVNrZ1qegjV8rwhaTZ
	BLHvr0UJ6YFKO3+uKw5LUSEtCW6NNgUEBHwCdC0L+Xc7PaFHaYtQ1vCObH5x3lWBouzeVasb6eZ
	mZo5qTHBPKRJOh1RqBpXQ2TrPO6ae/txpI2LUB9KdhdSMiSgm3oUAtEXIeheHbGpLQeoa4gMeiQ
	DW8iVScEIrummpyt5pQS/gIl7wVDhjM19VEmEj3Hs43NUak8GTaq90HZazKIOvZvvb8wXZSPA0N
	/dUuTeEUGAh3vYbYdD7xaspyTwEVnG/xy6XmPnTHCjkuDi2IfcUNJkXbQc0q5GH6DoNXcZpfFcX
	qOeNbVrPyka5aCh8O6yVA+HJ9mYtz9m1+163crIGVwwWkeJWdGHUAZjhwMDtWj2N97FNVlXzbTQ
	F5xdWKOpOowIIZilluBPGO7uXzX6m7YwqVhcQm5wHVXpjN3C53omucVY784+TF1wHGg/we6J/z0
	ED7SxDa85IOkhgatLfw4gNmp8+8kmsZd8nqB+300nKDHphahuPEqY/KJw/m33yGq2MeJoV3zVnF
	2ExPBqjZhMNvy2MNuQWps0einLKpEK6mATZ0hCgnUaVrJWWSJ/7yg5WOvTAs=
X-Received: by 2002:a05:7300:cd93:b0:389:9662:df38 with SMTP id 5a478bee46e88-38a725a0768mr6730100eec.5.1797590653293;
        Fri, 18 Dec 2026 02:44:13 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:13 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v7 08/10] ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
Date: Fri, 18 Dec 2026 10:43:53 +0000
Message-ID: <20261218104355.47010-9-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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

Without metadata_csum, EXT4_IOC_SETVERSION lets the owner of a file
change i_generation, which is part of the key of the delegation bloom
filters. Set it with inode_set_generation(), so that an inode that is
blocked from new delegations after a recall stays blocked under its new
generation.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/ext4/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd40712..86870fbcd216 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -14,6 +14,7 @@
 #include <linux/compat.h>
 #include <linux/mount.h>
 #include <linux/file.h>
+#include <linux/filelock.h>
 #include <linux/quotaops.h>
 #include <linux/random.h>
 #include <linux/uaccess.h>
@@ -1611,7 +1612,7 @@ static long __ext4_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 		if (err == 0) {
 			inode_set_ctime_current(inode);
 			inode_inc_iversion(inode);
-			inode->i_generation = generation;
+			inode_set_generation(inode, generation);
 			err = ext4_mark_iloc_dirty(handle, inode, &iloc);
 		}
 		ext4_journal_stop(handle);
-- 
2.43.0

