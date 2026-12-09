Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807473;
	b=FOSCOdOlocmGUXE0RU1dMcae/qonV/T4WRjQjDK5D4wF1nsmCpZ/+AB+SM55M+dTcNAM
	 9DaH+emV+Qzkjdq1nWel+he+FCdg6P1oJPTqTWXIc3zhE5AwsOaZI9k6PbiLhl0ByVfZr
	 mW1bbxoGwmvHuP6rFe7UO5FAetxhLOt0DVW0mI3/VhlZftPyGrr0BKKXruPKprT8hryPo
	 IMBZZ8TJHsRyOQdsqmjqKJ4NrT687626R5IERob8I9Rmyq2c9M6DSKuwOkJWsOd60Ybae
	 va8M7wpd7+1/muJ+jy8SVp5ZeeU55TIttb0qqSPz+LvE86kYCqr27JwF9o2mXvtY8Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V7DrxJHBjM1epAwEXs1i1M3trn8sy2cVgPGw6rmqIq0=;
	b=Lkt7tgkj+gGwuB4Wzgqc0XQRZxDJHp4Sf+OsfYztyWxEuO7m3wlpHGV4nKDNQn9lJNDW
	 3ZAgECoipzYsq64xjzUSJoRoqtEKhHfyyPx4pJlcItfMtUEiQAt+C28Idnt0QbcUh4ca4
	 Pf/1/MGQ6bthV05cFAHrT4tsZKGxd3yCWOK6JYjHXM3h6bsGPg95V8bXquejFJHmFof/D
	 FcoVwRsRcpkDjY53olp87MwrI0vcMuJdrDBcN+zVmfK26PCqD/2PLmRFgeDkKB2me8BF6
	 9G6vkFAQpznaTBhB4OQ5qw9VnM1TToyd/445YKGO0AmWXvbDiu7Okr1CwvjEDpuQHKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N/i6oKBG";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C451B606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C451B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/i6oKBG
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1289548c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807472; x=1797412272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V7DrxJHBjM1epAwEXs1i1M3trn8sy2cVgPGw6rmqIq0=;
        b=N/i6oKBGU2sy6S8NCQJ6RaY/os5fxM9WEfSdB2+DSUjG60Pe+1NUucl9TY7bqRc8Hm
         lEemNf1vrKKedlozmbZUCaeMGxJOj/SQluiwTHFdj3ZahWnAFDGV8aLYrGC3llIQzCaK
         gVqnSGyz92Vu1I1E/oRq89heNVDevVlWrrvqUwVLqyXDuFwdeh0sAbal/4xYAS81ObaS
         jzU+8+F84iC1u01i0N0pEZIV4xFGMRADyncdi0d+gOLye23BN3TgZNSWysE9VFA+GUj6
         qNAlStrsNbexE2lrUZCItWE0Us6guN0gbfXizydXVmgXfMjcRqrSlO1+UHmBQQTjcCqn
         9m3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807472; x=1797412272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V7DrxJHBjM1epAwEXs1i1M3trn8sy2cVgPGw6rmqIq0=;
        b=bfP12dg/qmFHFpSU1DJhYch/e8IvYGM6fHudOvaOhlzUlyPniWK00e9cUGmlHLogVh
         wfv6EfVUk/ZxKQOZpzX8010YIamxGmi1/Wxc6DBPqAgLivo8aE8T1U38dAwtEtpVRSHx
         ZqrUhfobXzCXiPoWNYKcwmr3+BUmrXABJOgiugLrWRwXHb+ICYh2jtbduRxVqEiy0gwo
         Lrc/4DUjIVHhSbxAwrZjLtqO9qvwb2rL3PnuzuE4/TJQY5AtQkYRGyCyJwdcmS1/lO+J
         tzIYrVSSm9fUSnAY5BhaV30h3eYmvSuWcHGNfTb2DIYyGu5SZHB2ZRDr6jJ7ptEq1Xkr
         yN1g==
X-Forwarded-Encrypted: i=1; AL+hErHBQhbklU+vqSb0t79ylnvHt6tC6ZK6j/VD3SSkIu+EMDbKJ+7m+Xz1pr//emkNyb4eG4IkZAvrqVXu7qU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cA/ahodzKAC93DLUgrkL/kHXofOhnVKTh8zkLHD+V2dSQEdWC
	kyjfHkuB2aiSmNZcbVDGw8UKpyef0+eyJqKqYS4f6TjRRJiIJ3LqIlJQwd04hg==
X-Gm-Gg: AZFdTZf595wnHR7F3duWAfLJ3+hKKJS2w6MGLsZevAneCLfJrYGxn+ohYirCxtp8w9S
	BEdJZEbQgrL4jgFeuD1tHGDbvBJlP+LG+pv6VU8/xbd0cvn0TD7YVcrMJxHRaj3b4Lq1Kh4kVkd
	+6wzN+aqixFjUra0mM8iW+VTcY+ejPz8q03dXBXfJ1NghXhAN4s0IY/tvq+QByb/5PRExiYgzT6
	D9bE3H1QXxEL05a57Fen0rrjl6mnbVeN+TekuBUyfVUwxVzGTpJ5tnVySZ+nWtQp1a6TxResXMH
	EpFHCqhsXd7g++ak0LmifyEaT+ThA1GacPBxqWs4QcqR6Tbrhh+d7ayvvQBdC9GBzlOEHYQTZs3
	+ZBwnEYg/ETv4aLV0f1ZY1j72MqX7ZQzEb6jGyZDpD141/hTjJQU1u03C0f/kzLYo8vTU3SPhqZ
	LPweW0EOosff3tkd/GPPgPjYeSqnn1zztBYt+r83xpJHINXZz5RR34L4yeln03mUYUme0tEu3ZT
	AONvdkReBOytHJPiUc4Y2N3aVTm2UZG0B8oBTt4p6I7SDLBUQqUqV2LiundVlMm2rp5aYdFMzC7
	5/EbGJH+stdu/mMephBtMiDLbjWGPTab6tjjd9oP2w==
X-Received: by 2002:a05:7022:b1cb:20b0:1b2:48db:23dd with SMTP id a92af1059eb24-1b5fe889f57mr1800173c88.16.1796807471996;
        Wed, 09 Dec 2026 01:11:11 -0800 (PST)
Received: from 10-86-26-218.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm13227006eec.3.2026.12.09.01.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:11:11 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] KVM: selftests: Clean up in stats_test() when no stats are defined
Date: Wed,  9 Dec 2026 14:38:59 +0530
Message-ID: <20261209090859.205245-4-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209090859.205245-1-gokul02k@gmail.com>
References: <20261209090859.205245-1-gokul02k@gmail.com>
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

stats_test() allocates the id string before it sanity checks the header,
and returns early if the kernel reports no stats descriptors. That
return skips the cleanup at the end of the function, so the id string is
not freed and the stats fd is not closed. The callers hand stats_test()
a descriptor that nothing else closes.

Jump to the end of the function instead, to a label placed after the
frees of stats_desc and stats_data, which are not allocated yet at that
point.

The id string has leaked since the test was added, and the fd since
stats_test() took over closing it from its callers.

Fixes: 0b45d58738cd ("KVM: selftests: Add selftest for KVM statistics data binary interface")
Fixes: 87d53582bc8b ("KVM: selftests: Clean up stats fd in common stats_test() helper")
Signed-off-by: Gokul K <gokul02k@gmail.com>
---
 tools/testing/selftests/kvm/kvm_binary_stats_test.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/kvm_binary_stats_test.c b/tools/testing/selftests/kvm/kvm_binary_stats_test.c
index b7dbde9c0843..87543b95fd60 100644
--- a/tools/testing/selftests/kvm/kvm_binary_stats_test.c
+++ b/tools/testing/selftests/kvm/kvm_binary_stats_test.c
@@ -53,7 +53,7 @@ static void stats_test(int stats_fd)
 	/* Sanity check for other fields in header */
 	if (header.num_desc == 0) {
 		ksft_print_msg("No KVM stats defined!\n");
-		return;
+		goto out;
 	}
 	/*
 	 * The descriptor and data offsets must be valid, they must not overlap
@@ -164,6 +164,7 @@ static void stats_test(int stats_fd)
 
 	free(stats_data);
 	free(stats_desc);
+out:
 	free(id);
 
 	close(stats_fd);
-- 
2.54.0


