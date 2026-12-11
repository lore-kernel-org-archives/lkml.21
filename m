Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004790;
	b=wiEFikg8GS65Hik2C/4fqOBiZAArKGfzCMhHATVUnQQ73W7QSQhzZJYzxpFBhOJUN2Ri
	 LfOCErkwTVzrGAQUY7VZiy8ucTwzZtZqBzvhiwSe1nZ1Z3IvJYnnLh3DK8C8BZcmzgY61
	 ywJArpPJ7Ce1UbB2ZVexlsgyRJ1JUFnBluOG2mj/H7g8rDIBOgXE1Ugyn8Cd29CTFHVw9
	 nPSSvW44oH5iKBKQLcMbVof/aptKqVkoMPkmcRgCpqM06pxIDXn2jqzos+6EqBEUoQT9z
	 H+3rNUQw0vSlgN7QrvR62vbXnXYj+ErMJb3CjWsCZJi+tNvmdYwkS/qVbII9j04q6oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aPr1NGP5g6Ts+sYBtVWPgQIuVYhEShnM9ovoHLxc0BM=;
	b=IL3qWPm3BqCYA9SSSjltlHSiN4hbcA5e28JHSXyaA6kWPqRX+qCw1/fJcsxY4cGghIxS
	 HEzBrtsaz5F/hq3sk/XeUcT+t2ePg46Q+7I0uv3T1kVcxtWLH4ULCt/oN6wpK+tVKvAdf
	 A0ZM2ETjWDvgAVoCBzhJEf9YW2fSCDJ56lM8Vg8x28FPKa9YTYpD+8blHS5JJCvmAB10B
	 MbZ/F1S1Ky213zL3KOPDpE3xW6rXyGS2hIPgR2BWqW4UUqRDnWHTktdvvqMJ3ftLB7F3r
	 0M54x1xzzb48Q7JsK0BBQSMdtcsI2x+Nn6eujUGUO2pbwV3qaOImpeiS4JXEm6t1rKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vcx52jCp;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEEC606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFEEC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vcx52jCp
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so767281a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004789; x=1797609589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aPr1NGP5g6Ts+sYBtVWPgQIuVYhEShnM9ovoHLxc0BM=;
        b=vcx52jCp9Z38LLEVezYeW5FRQqW3RJoJBgj0616vmgsZwV+o17GuSCPPadzSVcKtEY
         /IDPWOdvfQeSlVs0i5eE7FcDsjv1YH2dVV+7jyaFra7+eTTtAGK+VBlNYwLajotQljXu
         Jtvks+ET8cGo/rt6QQ28xxMfDPWct50j3EtmvxO8wbzD9avferbJJDfEv0yQK32IHPxp
         61b8zn6Crq+yOrkFCWrwlHSzX8EtEpf+Vf5Z9CRAtNeiG2KNMyZqoobhINDxgvSeDMwd
         sLiISx1YGRWbeXNZTCTHb5HRQkmrdAKfjsIjxeAokGu/HIWbTE62hLewqV99ZRtHIMOO
         tm/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004789; x=1797609589;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aPr1NGP5g6Ts+sYBtVWPgQIuVYhEShnM9ovoHLxc0BM=;
        b=uvzGC7SEq3+fjzdkeqrTqZ30Q9Rwrr2rlquuRlqijtwlME/T3cZ4pZaBQB0GEq8u0v
         G7NqXPZKbcSew/6vGh7cSJrC6xJ0XvD/8Ljo489rRR+K0ZknBuy+6Yz1MErzfbmptljK
         Iczv8bx0vfS1Hku3JHcwlf+48eu9Xfq4kD9W8pmeOe5K01Gf3inR7RTvjRdXGYCxI010
         wdHpdZ8MPsi4QfY4SQrQivJ3KcFPyEUUK5Iv03H3f/aYJNb0qKqjhuxM26btG8XB0q6p
         OuimZ6ob0LjhudlimrQujQW10RsHgxjDH5iJlgX4I3FzG85sN2WB4W4Qho22VKfQUWFl
         Xa5Q==
X-Forwarded-Encrypted: i=1; AL+hErFAhRxuzwW6s9TXaO2u6wfEYtiTkhuxknK3z+q60iCJGFPSdLtv4neMwuVEQZAj/UWOSNGi1Y4YnDvi10w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHm9ljIIxeCVF7YhsovmqMaHvstw6q47ePseqG7lEj8Pxe+U3QE
	2xOeth3DAqpkzctw3s46PmlWxMCDsTBtEo4eNwYKWVIANnw7smTOMkxl
X-Gm-Gg: AZFdTZc7kr+zc0g4HuDvCP2jYMIsQ+vLiu9LaVmBh40GOtc7DBy1jsm6F0C7Cr3n3/0
	ImTXLGw4u3bYKNS+hXK0L5mokRdNUI31TaEL2DmB/2rmSBLfDIcjfaPbTgeQSSne+veE3WmzitF
	WwvtAZCBylyeNmB/tqGihqmlXnfzydnkthEmAZCwy+ud7ovbkVN74GiWfB2scxZsniRq/TCJ+/+
	Q/kkahmn45h01gNfSH1bTd9qRep3Q3zVrbktUmO3tTdax67T4E/3fdyn6ZWh3A4x9o7e+n3e28R
	nQOBPtGYWRt1F7SbghntUfpevYVDFJidpgHHuvwhmiUFw7L9/pcGjWhPEQYJCjcm10EJfd0jeYw
	5GkprZnymiHiHO8TxUmv7WkkuRNbbmpnjsEajF3n8MnLKoIUBVUjKNk5a5SH3CfIuhOBd5LA+ub
	ASbsPNu5i2DGCZ6ghotHSQu/u/HLli6LnLR7YzdSYfGQV5jjrWKZQKgV5kM9gFxbP+0mmdjnhK/
	DmAf/oApTTGmgHhQv4WJP5nY9gvhFsQ0PVEy4iBcS3bkIe6OVXya/xLQJv4LCX5i+rkd4Nw+fW5
	nw6Yxp03uN1AgCJyodiz1juYMn5HT2i4WNFQ8lrC5hH1V+Cx2W/wQoqIKReNDinvyPFv8GuALAN
	1FeIBfHG5Bg==
X-Received: by 2002:a17:90b:57c8:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b8ba1c739fmr2716976a91.3.1797004789051;
        Fri, 11 Dec 2026 07:59:49 -0800 (PST)
Received: from yafangs-Air ([240e:46c:2210:543:740a:5877:815a:700a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cf6f5sm2166014a91.2.2026.12.11.07.59.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 07:59:48 -0800 (PST)
From: Yafang Shao <laoar.shao@gmail.com>
To: jpoimboe@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	song@kernel.org
Cc: live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yafang Shao <laoar.shao@gmail.com>
Subject: [PATCH v4 0/2] livepatch: Reduce tasklist_lock contention
Date: Fri, 11 Dec 2026 23:59:21 +0800
Message-ID: <20261211155923.77140-1-laoar.shao@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Patch #1 fixes a pre-existing issue on PREEMPT_RT, which patch #2 relies on
Patch #2 reduces the lock contention in the livepatch transition

Changes:

- Patch #1: move the preemption disabling from klp_check_stack() into
  klp_try_switch_task() and use preempt_disable_nested() there, only
  for the current task (Petr)
- Patch #2: improve the commit logs and convert
  preempt_disable_nested() into preempt_disable() (Petr)

v3: https://lore.kernel.org/live-patching/20261126072829.97792-1-laoar.shao@gmail.com/

v2->v3:
- fix a pre-existing issue on RT (sashiko-bot)

v2: https://lore.kernel.org/live-patching/20261123024119.16154-1-laoar.shao@gmail.com/

v1->v2:
- improve further by skipping the second pass if the first pass fail
  (Josh)
- fix race between klp_try_complete_transition() and
  klp_copy_process() (sashiko-bot)

v1: https://lore.kernel.org/live-patching/20261117130848.65142-1-laoar.shao@gmail.com/

Yafang Shao (2):
  livepatch: Disable preemption when checking current's stack
  livepatch: Avoid blocking tasklist_lock too long during transition

 kernel/livepatch/transition.c | 65 ++++++++++++++++++++++++++++++-----
 1 file changed, 56 insertions(+), 9 deletions(-)

-- 
2.52.0

