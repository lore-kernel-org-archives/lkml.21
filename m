Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797205133;
	b=AlLjGwsqgsm1if2O3G41R6Jqyx/eN2MEFXoV8cvMmPjsLUf1oETJYT+DGzWtZUO0PW3f
	 KJKmUfwB8QICFyTU3QK/t0xRlND9/75TFXgIKbypVVF5shTN7Xrbly2vKF2ABGY2dmT6S
	 bwdBluOUXhMUcDBAHE2lna/CYQebDYkXKzjKkv8Z1fRzwaKRKeMPKUv4ca1k4N9D1uTSr
	 iEoNwFhybHzT03Zi9V2GE5NU2uMRLiV48+LUS4hw3vXUh783lWKr+sL6+ub8W3k0Qi3OS
	 a5ueIv4klRbN1HDpVtXmSqwcrTwAFyIg5QwYVNHUbQtIzPpzDitN7xGI0zgByFnDInA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205133;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fculM0NEkCWdkZm8rEjKBOUZoeL4yb7bx8oebnjVvtY=;
	b=C4+iHUqJLBCAKK+IVX5GE3o+CfCsS5ZMTEqHACFRz+MDt5wKoMy6mxJNuePYUNrGNLH5
	 B5i87j+x/Iz84ztAxFlR+1CHriejT1Tshz1320fpzAE9+L1i1VS8elBZMbi5r4IZDbGma
	 j9wVoKfMsTfcsSzg1d4sK/1iU7B2Vt3r4cshT+/JzCaR5Hn8FJctVdT1nbjngixo5q7FZ
	 OtVeli+W69A3MGqDnj14Fg8Pu8fllR4pBILmCuyKStYjY1TzntQzjvyb6tI0CmxKRnPX2
	 GnWEcfQsEDThwtjxAygjtf6omwGb7U5fCqqdPpu0TDgnS1TsmHI0IjUL0Rf9/rXM8bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=dYpCeeaM;
	arc=none smtp.remote-ip=185.70.43.171
Received: from mail-43171.protonmail.ch (mail-43171.protonmail.ch [185.70.43.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3002D606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3002D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=dYpCeeaM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797205130; x=1797464330;
	bh=fculM0NEkCWdkZm8rEjKBOUZoeL4yb7bx8oebnjVvtY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=dYpCeeaM4UUGZ/TYXg3QylS42r060nNo2u4sf/rwCMJ9H2v2E1hujz3ujhvJIFJB8
	 NbrgVEXfE0t2lnBODgw6SnQDqpOzb+h9Yk176IeVoAkaH4BlVNX+tuBhfBaBy5wWYY
	 ZAdeXskrd3Z+2nU8+8oc5HRU/CS8ucTP70DE36sW8Qlh2pV118UI4BBH/qSYc3FkjO
	 J94aOWD6qny039f/ZuWLFAyxdj28uJlMHzVfyohbb6mzl91VnVtUu+ArjpjAuMQ8TE
	 WTsLQQatbJ7UsSoR/2M/9RYKw7+FHJR/Oe4fWK3Ii+U8NiB8hTPoSNbUs/2aWPsZgB
	 LCCrmL6aaoCrw==
X-Pm-Submission-Id: 4jnfs33blJz2ScNl
From: Miroslav Cimerman <mc@raidlab.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	NeilBrown <neil@brown.name>,
	Shaohua Li <shli@kernel.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] md/raid10: mark a row bad on a recovering member when no copy is valid
Date: Sun, 13 Dec 2026 23:38:35 +0000
Message-ID: <20261213233835.1407453-4-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213233835.1407453-1-mc@raidlab.org>
References: <20261213233835.1407453-1-mc@raidlab.org>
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

When the only valid copy of a row fails to read during a resync,
sync_request_write() finds no source and skips the row. The recovery
that follows can skip the row too. Without a bitmap it skips every row,
because the completed resync cleared conf->fullsync. The recovering
member then becomes In_sync with its old content in the row, and reads
of the row return that content without an error.

Mark the row bad on each recovering member that was read and holds no
valid copy, like fix_recovery_read_error() does. A read of the row then
goes to the valid copy, and fails if that copy still does not read.

Found while analyzing a FuzzyRAID finding.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org # 6.12+
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
v2: new patch.

Reproduced on md-7.5 with 1/3 and 2/3: RAID10 near=2 over 4 members, a
power-off during the recovery of a spare as in 2/3, and a read error on
the surviving copy of one 64 KiB row. After the assembly the row read
back zeros without an error, and no bad block was recorded. md-7.5 alone
also read zeros in the row, within the 86 MiB that 2/3 fixes. With this
patch, the spare has a bad block on the row, and a read of the row fails
with EIO. The tests of 1/3 and 2/3 give the same results with this
patch.

rdev_set_badblocks() fails the member when it cannot record the bad
block. fd4d44c14ff6 ("md: mark rdev Faulty when badblocks setting
fails") added that. A backport to a kernel without that commit needs an
md_error() call on failure.

 drivers/md/raid10.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index fc5378a8e850..c07cfa55dcc0 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -2337,8 +2337,26 @@ static void sync_request_write(struct mddev *mddev, struct r10bio *r10_bio)
 		    sync_copy_valid(conf, r10_bio, i))
 			break;
 
-	if (i == conf->copies)
+	if (i == conf->copies) {
+		/*
+		 * No valid copy could be read. Mark the row bad on a member
+		 * that is not Faulty and not recovered here, like
+		 * fix_recovery_read_error().
+		 */
+		for (i = 0; i < conf->copies; i++) {
+			struct md_rdev *rdev;
+
+			if (r10_bio->devs[i].bio->bi_end_io != end_sync_read)
+				continue;
+			rdev = conf->mirrors[r10_bio->devs[i].devnum].rdev;
+			if (test_bit(Faulty, &rdev->flags) ||
+			    sync_copy_valid(conf, r10_bio, i))
+				continue;
+			rdev_set_badblocks(rdev, r10_bio->devs[i].addr,
+					   r10_bio->sectors, 0);
+		}
 		goto done;
+	}
 
 	first = i;
 	fbio = r10_bio->devs[i].bio;
-- 
2.53.0

