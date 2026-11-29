Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980334;
	b=qUQNnZ9BM6AX92ft1x6czdf5EkxzLBQbv1DiB9aUs7SFCgCeN+Ap7olgWD/TpET+Cavw
	 JrP1wL/AriTQspS+JI8tnEHHu7RECtPewHA+hlNb9CXyvJna+tfdBNvfDdiAEdMYeDR/f
	 XXWacNTV7ralbtRZ0iP00tLonuUmzIEADrujD8Rbin7m/kkgODDkBe2IMcMVa65cnBHQh
	 dcWR29ndG/r5xRSccFv77IiEF0/lL/Ns8UKh6LynGNzclrp0UFApBevx8uYgaL/s8LgEX
	 o2d8HZpIPZ8+wuyuhuQa7gEP24/aOC0rnlbBtDVSXi8DZIsbiO+zpVUNgrOzMMDmT2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=vkyCoyc+v5RATviYfEa2L2YhYWK0RUSzBZGEvVymqVo=;
	b=HM7nZ54b/Mswfu9gbBP8QaVdMoKixhCvN4/5VNMlzBCVPHXCcHSNHQWGRppsAoFXH9iD
	 +MdDV5T8AlvoAIcf+meia0fBggERFAa4kM0htlcz3uj1e+TZgbMvTk7Mnap6Na9beKbp9
	 9LGo4WKXp/65Uslz/vIwUZCi2Kgbt30gbD9b0f9+2VHA78Jv+Ay3gj1gKJV0JgA0UA2En
	 0jSRb2wLhTNO833wggWA6jeKtt6Qe22FKtqxUKWbFem71tFihXK5dbzZLKG+I63gyAbwk
	 JQXk92uEC1gsKByLxiXlk3BAjuN+hE6rS6q85z+t7CHHarSyRhbUq2YdCZKnnRJ6rFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vW8F2lkm;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3092C606A334
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3092C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vW8F2lkm
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67da62357acso12592248d50.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795980333; x=1796585133; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vkyCoyc+v5RATviYfEa2L2YhYWK0RUSzBZGEvVymqVo=;
        b=vW8F2lkmYqgWyEksz6Ze3gX259YhLxJLeYX+L1KZWdwNx0oYC+M2oEG5/BaYYsZAXQ
         a+V3rQBXOESUnTfdDKr803LcmWg826uENl1zAteUlKQL+qFcThQPHm25asLeaQ46pLJs
         zQYRwvuxgd+U52c9kUTVb5SLQVFR26u+ebbV0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980333; x=1796585133;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vkyCoyc+v5RATviYfEa2L2YhYWK0RUSzBZGEvVymqVo=;
        b=ZCAtmiGxeCfNuCuQsCCM4v7Pf5BdNa/di3h+WEmLa9ZwCIAwtBiO5ifGeGezvdZ1X1
         4qJ0pLRR24h05XAajHzpMXkSbHmdSd60gK/4KDMVUIqJclwb/3hu9umMVaWpUcRN6RxO
         u6e7CyzuDJ0w+dtmiQfRfIiMFdbFnfaG2fm2KcvxGnEJuTmuVXd2NhwN5HsdWHGGqsKt
         oJQcCPNUGZGp3V53hoe3r00iZeBJyVRsAXOxmjr3Z33GtfAM2v8trTU6WehmVRfbFsmh
         8eZ+S8VM0dGX9WK6K/4FExc4kxKZRl5PSJUqgwIVp+W8wTJakaI0wSt9IKCAV0Af45yY
         jRkw==
X-Forwarded-Encrypted: i=1; AL+hErEYtUrOp16oNg+LePc+RD+A7LlV/NM9h6OJOQa271bKbH8CQFqZRKhVmYHJPpnqzSejWJDXmduLvEKQsKM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Id03B6fRiQHKXOxvqvjDjhztgRocK3tkt6LRnQDmLAR6xd0so
	O4N2tsc1iL6ick+2Xjhd7OswhmRq2xDQMUlznKgqjdcP1vWKLaAmfTg5ROJEZ6Uvwos=
X-Gm-Gg: AZFdTZfvAUkuzDg3CQRtj/6IAsZCW7v+e4KmHxV/i8jM8HCe+BoKnAHzb8NO0rpKAXu
	mgVAxEFr9DvJD1Hf7sfu7lIYIXiwRUwTUDt7DPEh8CeKsHyaE/5wlrnrfk7Q1/4MT1pxj4lN2Yr
	4NxpIHP1qp6rx3RQijc6nH32sT5i6Z6vOo+V0momY9jidxBtERvrHOHemtLoIqK1x63jR0zIBD+
	lCML3EvBZSvAo16jodMTZFbBLAmjkYYURb9pKN3muFanyaZIyqz67R0jrZBC8HtCW+SNjD8Jg1S
	qRJnHrMQlbbl9RpYHLsu0UkVOpr+OgxghMD3JQPjlc88XLNlvUcJPlAsmFPYLk4lKFuCPRmHfCT
	x6AoDCJqiggvM0jtgS2NVerWRFxop1L5uSdGQOcuyTWRcCGNZwMSR/nYaQY5YSwIUjIwJ039wJ9
	d111gM1p7tXp9/J1xuKava0vAXmGmnXCdkKkJqrGfqN3RlhhGa7qfYOHHhZ/c7MX8uY4m5HMlHV
	4f4j0M+zFc/S37UJvcfJfN52wVNsG/urLjJGKcwF6CxCr1BcQznOT9O2BgZ7/NrP+3SEhBkwNus
	NoGqRMwHJU/1GOlCJT7QHMIDKPzS1zBqnNzpu/alt2HJQnqPep56BzFJ7r2cTAH2zt5OLk1PHsx
	4M2/QrlB4bnQYMHy3PBkIUua6TsRJPRpvi8CvIftnETxglU4RYlyX7SQRdDP7+MMH8GwY3/OzhN
	ZfagMKXZNd3gyOANBGUytRpQdAxiWHUliQOF0dO/pbgnxL6LxuvYBGFaxCyJb73v9hmsaLGUW8D
	NOnhntQnsRvDNWQlmWfnONT
X-Received: by 2002:a05:690e:5d1:b0:67d:bdcc:4236 with SMTP id 956f58d0204a3-67df449a6a6mr9328480d50.75.1795980333221;
        Sun, 29 Nov 2026 11:25:33 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67e6aeb61d7sm3863130d50.3.2026.11.29.11.25.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:25:31 -0800 (PST)
Date: Sun, 29 Nov 2026 11:25:30 -0800
Message-ID: <5c2386eb39d873c2a5e875d7221f7f32b0809300.1795967558.git.chris@chrisdown.name>
In-Reply-To: <cover.1795967558.git.chris@chrisdown.name>
References: <cover.1795967558.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 5/5] scsi: sd: Fix truncation of WRITE SAME(10) requests
 that don't fit
To: "Martin K. Petersen" <mkp@kernel.org>,
    "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>
Cc: Christoph Hellwig <hch@lst.de>,
    linux-scsi@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Bart Van Assche <bvanassche@acm.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

The modes and the limits keep most requests that don't fit in WRITE
SAME(10) away from sd_setup_write_same10_cmnd(), but they can't stop
all of them. One that gets there is sent with its LBA or count
truncated.

For example, bio_check_eod() only checks a bio against its partition,
and it does that before the bio enters the queue. If a disk shrinks to
2^32 blocks or fewer while a partition on it still ends above that, a
discard to the end of the partition is sent as WRITE SAME(10) with its
LBA truncated. So is one that was checked before the shrink and entered
the queue after it.

The block layer also doesn't split a discard when max_discard_sectors
is zero or below the discard granularity. With scsi_debug, 512-byte
blocks and an unmap granularity of 0x10000 blocks, a 64 MiB discard in
writesame_10 mode goes out as a single WRITE SAME(10) with a count of
zero. scsi_debug doesn't unmap anything in that case, but in SBC a
count of zero is intended to imply that every block from the LBA to the
end of the disk should be unmapped unless the device sets WSNZ. Writing
0 to discard_max_bytes while a large discard is running sends the rest
of the bio unsplit as well.

sd_setup_read_write_cmnd() already fails reads and writes beyond the
end of the disk. Let's fail a request that doesn't fit in WRITE
SAME(10) too. The block layer still has to learn to split or refuse the
discards above, but that is a separate fix.

Fixes: c98a0eb0e90d ("[SCSI] sd: Logical Block Provisioning update")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/scsi/sd.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/scsi/sd.c b/drivers/scsi/sd.c
index f4db971d7abe..ab264a829930 100644
--- a/drivers/scsi/sd.c
+++ b/drivers/scsi/sd.c
@@ -1188,6 +1188,9 @@ static blk_status_t sd_setup_write_same10_cmnd(struct scsi_cmnd *cmd,
 	u32 data_len = sdp->sector_size;
 	blk_status_t ret;
 
+	if (lba > U32_MAX || nr_blocks > U16_MAX)
+		return BLK_STS_TARGET;
+
 	if (!sd_set_special_bvec(cmd, data_len))
 		return BLK_STS_RESOURCE;
 
-- 
2.56.1

