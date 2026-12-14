Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214890;
	b=Y6bi38pk7KG34A4qHdiJkwh8lVCCem8JtiCV8xgFeH+J0YpV5vYbaeVnyiqWvCG3UY7A
	 5hJNT659YASea4eQsYEELWcXYogeBtBxJxDAnIUkxJUNAS32aGP8VrIugmbAzXcN8LTag
	 /uuWbfyl3t2X1nDThF0kA8PIxgsC9hu9W8WdoY+MjQxhISv4oOXoldAfS1jRZHR8QvB0d
	 TFOo1V3IIHFPDDGFhB82vZenxRNBoUCyMWx4VuA3QXZoJjUzrNCfNrPMPlqXzKtfVs85v
	 EFTuA9QJIxprBcZAFlPfovnhzczzkP6fXNZcqIA0hjrcyhiTAX3/ifFTfO9n2FhNPng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mSTbKObd+kOTPVpamyJ6X3SDZwjGnj/M6WKAP0837nU=;
	b=gJH+C7mi80Q5LhLNK4LfqoqCC3eenMy9DqnASsKQV+usfcDk+Ysb340pQ4p+dLK06UW3
	 O7JyUzpqNOhinWxPI7i6iyh2ldfb2kFlyfCuylG2t8riJwyTSTGZZ32jsO9B43B8MJVWH
	 YOp/A2voAHRGgZ32WE3jvEJM8MeHW0VyH+wzDZtsvDDKUqvdf+EEoUVukWTS/DCl5yZrF
	 UwoTopa/XY3G4abXuTn+OtDSETh3N1X/q/2gMZ6dgd8kv/azqHWU7BwulGoL0mYlTU3PZ
	 /2RFollucSeXebhLdFBXKl92fGv8ddve7aqO7pQiN7TzR2rHrAKCaS3gD16VVx5fBUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UzkbTUUG;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100CC606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 100CC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UzkbTUUG
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso3499391c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797214889; x=1797819689; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mSTbKObd+kOTPVpamyJ6X3SDZwjGnj/M6WKAP0837nU=;
        b=UzkbTUUG3TaZ193U9lZ4icgCiqFSwzTv5p36+4UKug+wg2xl4ozZtYAYKsbkrTxtt1
         EWVuWE6bTF6yAaJdRcDw5DJwmlRuB8HmjK3WoOGl70JiGqwh35iiyY3q1txOk8oMUijq
         kS+Pt0Q5FzcF/YLm9BQluDgftHuwQHHC9mkv7UpZejjEfFOIktbAmrcAKUFa6dg+j7EA
         BALX5gMvtvrbAv9ZQRcNYXcpSdlp/34F4ICPIF+sGK8cUCha9bmpfvRBL+mDdpOTVGQl
         qsuCq7Gy+4y8ag94WORKS1f3ZMjG57qy0D+KVo8m2pyxQVHMrfnbhguCicOdpFpz/u26
         22Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214889; x=1797819689;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSTbKObd+kOTPVpamyJ6X3SDZwjGnj/M6WKAP0837nU=;
        b=lo20PJpDuQGAmI/vKz++24Z9WJO93dYtuCcxR0lvFhSNx/eIRyLu5+9RwokHSUuvdX
         fVYJ27KUvDQxnduc68gzSdiL/CUzPhnHY0eotrNmYuGwFY66y0jeAG2Y7uT1c2NGQTOR
         ehj/N6f3AhPLiWt7I2sAkOL/U8coKa0tBZwVaYGV7qjTrH/e57G3sVMZd7nh4hh43+Dd
         6QIqCuslMpQhJ/MvrmC5df4b6fn1zh4VLYNZUfKv/4QRjcCJleyZwB1Xl2YS194CxIwb
         ui4U9Qr1f0b4qEgJE+iODLxYnxfuOpmXUDwQKHG85juzapUIUIU4I/eW1jCCTXGWR74W
         v95A==
X-Forwarded-Encrypted: i=1; AL+hErF7Et+TlhILlKnR6K/HPyWWI6z28YIvwDO1it0et+5YcU2cjTQH3t6+lYh89WvkUTxBgyskT6ni9DkQlLE=@vger.kernel.org
X-Gm-Message-State: APuU4Z84aW5kRFJ9hmGlR2l9ew5VDcTFsKMlGqbmb2/eAZ4/C+l2i+UU
	oAc5Z7HHTpvk9vmlHprHHdMUZFJn2TSUU0nrNrgx6PrBUmkXPPU+9N5GCUJNHoL5gvIUbfIszn8
	gEw1vAQ==
X-Received: from dlbvv1.prod.google.com ([2002:a05:7022:5f01:b0:1b6:12ea:ca78])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc1a:10b0:1b6:21d7:4140
 with SMTP id a92af1059eb24-1b6252bb739mr3582499c88.28.1797214888735; Sun, 13
 Dec 2026 18:21:28 -0800 (PST)
Date: Sun, 13 Dec 2026 18:21:21 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214022125.150073-1-surenb@google.com>
Subject: [PATCH 0/4] VMA locking API cleanup
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, ljs@kernel.org, liam@infradead.org, vbabka@kernel.org, 
	shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, rppt@kernel.org, 
	mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, surenb@google.com, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Fix a number of quirks in the current VMA locking API which make them hard
to use and maintain. Consolidate duplicate locking code:
- Fix assimetry in vma_start_read() which requires RCU read lock to be
  held by the caller and might drop it depending on a failure. The new
  implementation keeps RCU read lock untouched.
- Disambiguate error codes returned by vma_start_read().
- Refactor part of lock_next_vma() into a new trylock_next_vma() function
  and use it inside bpf_iter_task_vma_find_next().
- Consolidate VMA locking code between walkers in fs/proc/task_mmu.c and
  BPF's stack_map_get_build_id_offset_sleepable() by introducing a new
  vma_read_ctx construct and using new vma_read_ctx_trylock() and
  vma_read_ctx_unlock() APIs.

No functional changes intended.

Applies over mm-unstable.

Suren Baghdasaryan (4):
  mm/vma: do not drop the RCU read lock in vma_start_read()
  mm/vma: return distinct error codes from vma_start_read()
  mm/vma: add trylock_next_vma() for iterating without mmap_lock
  mm/vma: add struct vma_read_ctx for VMA lock or mmap_lock readers

 Documentation/mm/process_addrs.rst |  15 ++-
 fs/proc/internal.h                 |   8 +-
 fs/proc/task_mmu.c                 |  72 ++++-------
 include/linux/mmap_lock.h          |  72 +++++++++--
 kernel/bpf/stackmap.c              |  78 ++----------
 kernel/bpf/task_iter.c             |  55 ++++-----
 mm/mmap_lock.c                     | 190 ++++++++++++++++++++++-------
 7 files changed, 275 insertions(+), 215 deletions(-)


base-commit: 1c9340046806af8ad8f7c53b3d05eb4f9dbf8a14
-- 
2.56.1.987.g2ec0ab4260-goog

