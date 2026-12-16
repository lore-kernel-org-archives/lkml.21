Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418151;
	b=qHsoD/LPEQ/BzMxovgJqUuZ+qT3jcDsgXZgvzNP85sb4B/tT6b8QPfVtC5ncL107fvGd
	 730mva9yDlV+h0FboBXuldvKGTOO1K//2z5FWtC7TFho7EwQb/ObRWLUfBDMzboW7AgBz
	 rE7h3Zd0GvCG2/gUJ/5y/frvNU8823CmaQT+uAIH5RQKJ20NvEhybUqJvhY04lp6ZAyIK
	 OfJ2SW3ZeHWKtxXZxSBIK7iRFauAbvEAcVRubSD3xfY53WX0jcQ3VZSUDmEXKPKY7RFD/
	 3zKfaQi6NDbVwg81cUU4uHKlLkm3ssZy3YrHBZ3Q66ShDCmGd5XhxpzLbOPJMapvRtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1vXJ/unxkwMP1H21nrlB2JTZ4IBCOh1yAwPP23oBMu8=;
	b=nZM6eTEsJQubZjpRnwIKRaln4NpFmT/XhGBSdyCh6Mv1JVyuYmqvAzvTLO8MofOI+vbL
	 C3rkjnHoYRn8p3C4MdGInRAC1bKw241DlZF4mEU4kEeSJTlnO4klpG4IbLt3vKZ8im4do
	 uGw6WDQkhoKiaUt9vgZTFyJEyCs1SWIXE1cJ4dph6rcx3ZjPrjncOdH6WwVB9Pa5M06h4
	 cLMOkxr1yRtokg8oLQBqigLFcvduYqd6nXhiYAAExGHOjyMzR3Yys4VAdgAwNvAQ8RPC2
	 cPkZWqN0b54eNxrhLw6oPnZQt+gK6rY3d7FBWUH89Y7cJlaymyEHMx9fHt77Rhd9HMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=iX3+gOuR;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1828B606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1828B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=iX3+gOuR
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4e4b1b79cbcso100492f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797418149; x=1798022949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1vXJ/unxkwMP1H21nrlB2JTZ4IBCOh1yAwPP23oBMu8=;
        b=iX3+gOuRuZcbI2qcg5SOx9AaM46+50xhHkDUz9L1l9cQdLcUnqzycFiKx8bR4qpgOf
         SZR4hSaD8wBJmZVBg5iBr9sc6IVyaKzUF/DIIJmfgK7r3pltyzvUwYHPqAP4O0XGY53n
         KOV4KMrTJr3LmtTtJ7QTA1li/8LHC8Nu6GTEjYB/cOE/vDOE3T+k9798ImuHxCrJnfbA
         vSOiRJU/GB4Hm9mWaALKN8vyUdPMuGyuRryvgXs24CxIrpG3hkRqPTfU1ioFodYnPZuS
         dMEWxZ95Evf+4a8aMDfeQjVTxIQM9g2UROTHff7uc6IeK7tibxzmoCmL2bReBQMxBPe+
         akmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418149; x=1798022949;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vXJ/unxkwMP1H21nrlB2JTZ4IBCOh1yAwPP23oBMu8=;
        b=NH61F129GBSoHjN8dH7L9SyXdbbF/PIrixeHG0+Dws9AMTRxiJDBPdMXlpQA2biOYv
         /JH8sHqVhUTntpipShgl4Ec4u9szxQHX6fB/4JsubHC8585KjJsxfnhGCP3Q9JUByUxq
         zIy1YIir7BzuivP4TbKiNOGtO//wtolmFQLoYUoHfuORMNq8SB5VqJ/vTdhSqoFrRF4X
         e0/fMICSqtz+XIzVGrQkzUS0MJpLYe0iRR11yZ8JVuvNMH0WJOFppxNRXlXIHhRlZVT0
         ePmOUEq9U2W1mhTmTtlsmPxBeAk3gez7jJGos9lFJja8qgvOpVJKlt07LS9Tztbh5tNS
         QP2A==
X-Forwarded-Encrypted: i=1; AL+hErGchibGp/ALoZZ4sgCNSrGZrdsrOV66SlfA/zsjydJi4JO4RTaa0G90Nc/+Zf+djrfBd7Fy3bVWyxNWdBE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4PBCuCHQ3HP9lGPltNu20CJ1h2dpu5DgzcHmLXUL0aJBPk0Tn
	VxJTKLU/hEYWBL6+v3bcNjhHVSAZmL0qub/gQpEhR8iQXS57jr3HhGnXlL5m30Ucq20=
X-Gm-Gg: AZFdTZctyNbE36Np3ih9m6r65UbpuNnqmJmfqLl4pNnxv7RRcd528iaum8WhXpdgzT/
	H2e8a6LBXNmm7uLUpnbCqA/OzozH4jwtcZGyGgAODtjynoXSPvHL/CNmBECXLVOjjV90b+o3JUf
	jqvn9hTfnkRw8YLqL5ax+TKgti0HNwNrO35bBLbqw6Z2EPmBx9N4NT+g63zKcRptenGRtrNlQ2i
	ggBYOJlryrPUNy7Oe79wcDagd0apx92nrdtb1X1UBATxXxz1AVpmKg9AFVC7v0TAVlABfskaFJG
	1VBf87HFYK2GOl6if+zijvipa/s8varqrWtEtd7WEu3i+1ZqOGzrdSgnA9exhi8lFWmXiKjLLP3
	HDlesBIJKpWwW2ouQFeAd8A+YLI8WqRx0Yh9moU3JTZ/N8L2CnZajY8XXpx1Ur6HcNojWIJWGtF
	WO7jx4RK3JYKhf4IKXjIldn3sZNmQCiRZUCdlKeEX1HuCQfR8dJsE/f+MDSe++XLoExhLdMwcQO
	fr1NySnYZdHuUrbl3wIf96/aSTX97AoVKAz1v16LxocOwhwIdSNdW+r7kTixLz2UF4Vs4+/ipE8
	DkH+i/jBGTgqiO8b3I0o0THCXg/rlQVP6HNJIDHG2ZxhqS4CgWIQNLn+Gkzlnl+hsGkBjCosMsu
	XI2EaEW1u3V9VA+9fHJY=
X-Received: by 2002:a05:6000:420c:b0:4e8:dadb:3c27 with SMTP id ffacd0b85a97d-4ea5c13b893mr4086925f8f.5.1797418149442;
        Wed, 16 Dec 2026 02:49:09 -0800 (PST)
Received: from jwang-ThinkPad-T14-Gen-6.fkb.profitbricks.net ([212.227.34.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6f2sm4743854f8f.27.2026.12.16.02.49.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:49:09 -0800 (PST)
From: Jack Wang <jinpu.wang@ionos.com>
To: Yu Kuai <yukuai@fygo.io>,
	Song Liu <song@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>
Cc: Li Nan <linan122@huawei.com>,
	Xiao Ni <xni@redhat.com>,
	linux-raid@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jack Wang <jinpu.wang@cloud.ionos.com>
Subject: [PATCH v5 0/2] block, md: suspend md around queue limits updates
Date: Wed, 16 Dec 2026 11:49:06 +0100
Message-ID: <20261216104908.609655-1-jinpu.wang@ionos.com>
X-Mailer: git-send-email 2.53.0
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

From: Jack Wang <jinpu.wang@cloud.ionos.com>

Writing to a queue limits attribute of an md array while a spare is
being re-added deadlocks the array.  Since commit c99f66e4084a ("block:
fix queue freeze vs limits lock order in sysfs store methods") the sysfs
store holds q->limits_lock across blk_mq_freeze_queue().  A bio parked in
md_handle_request() while the array is suspended still holds a
q_usage_counter reference, so that freeze never completes, while the
suspender waits for reconfig_mutex held by md_start_sync(), which waits
for q->limits_lock.

Following Yu Kuai's suggestion, let a bio based disk suspend itself
instead of freezing its queue:

 - Patch 1 adds optional ->suspend() and ->resume() to
   block_device_operations.  queue_attr_store() and the integrity
   flag_store() call ->suspend() before taking q->limits_lock, commit the
   limits without a freeze, then call ->resume().
 - Patch 2 implements them for md with mddev_suspend() and
   mddev_resume().

Known limitation: md_submit_bio() reads the limits in
bio_split_to_limits() before taking active_io, so a bio already there
when the suspend completes can see a mix of old and new limits.
mddev_update_io_opt() has the same window.

Changes since v4:
 - Annotate blk_disk_commit_limits() with __releases(), fixing the
   -Wthread-safety-analysis warnings reported by Sashiko and the kernel
   test robot.
 - Rebased on v7.4-rc1+ (linus/master d74658b96e25); resolved a context
   conflict in blkdev.h with the new ->init_dma_buf_io_ctx() op.

v4: https://lore.kernel.org/linux-raid/ (v4 0/2, 2026-11-12)
v3: https://lore.kernel.org/linux-raid/20261102154847.198472-1-jinpu.wang@ionos.com/
v2: https://lore.kernel.org/linux-raid/e2c36f31-d198-40a7-a18d-156e1fd6fbb2@fygo.io/
v1: https://lore.kernel.org/linux-raid/20260909063029.GC29874@lst.de/T/#t


Jack Wang (2):
  block: suspend bio based disks around queue limits updates
  md: suspend the array instead of freezing the queue for limits updates

 block/blk-integrity.c  | 10 ++++++++--
 block/blk-sysfs.c      | 19 +++++++++++++------
 block/blk.h            | 21 +++++++++++++++++++++
 drivers/md/md.c        | 12 ++++++++++++
 include/linux/blkdev.h |  7 +++++++
 5 files changed, 61 insertions(+), 8 deletions(-)

-- 
2.53.0

