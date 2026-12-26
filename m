Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317648;
	b=GDEhBCo0s9Ky7Qbi0An3JH62F7lvwRiogidKF8QPjoSuJTH5PBWNtguy3J+/8AJpq9oX
	 BmFp9gTTeRMRfma3NBV2+YRli8JDgctu0sBEJbdhcjiQyDKAJ2KsRg9qXltW3MqNWABQH
	 Qio4ARWepMqqrGK/8ZyhWj7nOXhTnmsU1nBMBk4m6MY5j/0fs956mkDZYaXGv7kLNrEXN
	 w8erf+/eiaTZcHqVTNVcpJzTs/8y8fwJVeYVkza/d/lS8MREdTnKPBsVII7dybbd2Rp9n
	 /hTy6NirVp3kmfs+ssPXm091OeztYlM4EdpKJGu5UMj+dA97WtD6waCIH734sE9x5OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317648;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GCsOq/NP6USrlvnL3Cae8twHR/a/RPmJKcH1QU4qFhY=;
	b=uLB4fUNsYbbLp+B3h4pG/JRtoZHk4vOZ2F5MjzyTRxGK5S4P0/V7HXf6Gq/G0YdU0t7/
	 YaHmxHFuWOYrEOd+u+kursaWHSt1BKv7N3U+W1Sao1AmOUW5souHNop9/7DvkFaTB98m9
	 q6ZnwroPR/OjrxOTfRsfQucmJ2Tu1XnKcKJwpm8TMrdIZM6Nk0mwLhS5RmwE6BAqG0f3J
	 MHWg5NkH2+lomGFPXbKxSdM7rr6afgKH+YqtRu2Tb5cQK177WQkXbNK0halPQ5Z79vsHS
	 dGAOaJTC2JiTuyHToq5lABRVACNnSAzFxjSCNRHzs302u5QgpkLUGN4HnPPPyKN1sAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=tN0QKan+;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (unknown [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3CD606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E3CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=tN0QKan+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798317644; x=1798576844;
	bh=GCsOq/NP6USrlvnL3Cae8twHR/a/RPmJKcH1QU4qFhY=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=tN0QKan+3DDIkdVeof9oJmKsRTzxowI3driH6AVjpMyVWX9aLAbDjzw2zcEe8Ad2e
	 cbJ3TKqggQ0PSPrfiijZzry/HEqPnCuuaXPrx5dWv3Z/NpLbKNlYUf/csVprK4wc3U
	 7n9DZZywpDEaqY5pZwWqk5mupCqPXSQQVAOpw+6RnIMfQmU/LLG3jsSitGXIkAmowW
	 /XE9ILO1Eo2ZZ6uBMv0uYS/yBPcoWNE9jcfZAEUi3Unbd+Ev3huoalbFroMRn+oihh
	 EIY5MTkM37coaBL4EtGXR2x4+WdVJkNZoS2mPo3iAg0wG5T4Skke1tCgkq+JhsFmjn
	 /xDjxJjml9j5Q==
X-Pm-Submission-Id: 4jxZHY2DKJz2SdPP
From: Miroslav Cimerman <mc@raidlab.org>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Josef Bacik <josef@toxicpanda.com>,
	Zach Brown <zab@zabbo.net>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dm-log-writes: keep the order of the log when the target is removed
Date: Sat, 26 Dec 2026 20:40:36 +0000
Message-ID: <20261226204036.2050534-1-mc@raidlab.org>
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

log_writes_dtr() puts the writes that no flush has covered yet in front
of the blocks that the log thread still has to write. If the thread is
behind, newer writes end up in the log before older ones. A replay to a
mark can then contain writes that were issued after the mark.

Put them at the end of the list, like normal_end_io() does.

Fixes: 0e9cebe72459 ("dm: add log writes target")
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
fstests generic/455 failed this way on btrfs with a slow log device.

Reproducer, with a log device that takes 200 ms per write. Without the
patch, "second" comes before "first" in the log:

  modprobe null_blk nr_devices=0
  cd /sys/kernel/config/nullb
  for d in n0 n1; do
    mkdir $d; echo 1 > $d/memory_backed; echo 64 > $d/size
    echo 1 > $d/power
  done
  dmsetup create slow --table "0 131072 delay /dev/n1 0 0 /dev/n1 0 200"
  dmsetup create log --table "0 131072 log-writes /dev/n0 /dev/mapper/slow"
  for i in $(seq 10); do dmsetup message log 0 mark mark$i; done
  echo first | dd of=/dev/mapper/log oflag=direct conv=sync,fsync
  echo second | dd of=/dev/mapper/log oflag=direct conv=sync
  dmsetup remove log
  grep -abo -e first -e second /dev/n1

 drivers/md/dm-log-writes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/dm-log-writes.c b/drivers/md/dm-log-writes.c
index 982a240f031c..ecafc561b1fb 100644
--- a/drivers/md/dm-log-writes.c
+++ b/drivers/md/dm-log-writes.c
@@ -617,7 +617,7 @@ static void log_writes_dtr(struct dm_target *ti)
 	struct log_writes_c *lc = ti->private;
 
 	spin_lock_irq(&lc->blocks_lock);
-	list_splice_init(&lc->unflushed_blocks, &lc->logging_blocks);
+	list_splice_tail_init(&lc->unflushed_blocks, &lc->logging_blocks);
 	spin_unlock_irq(&lc->blocks_lock);
 
 	/*

base-commit: ddbc383fddf8bd27e9e49401ce775f5ec80b8fbe
-- 
2.53.0

