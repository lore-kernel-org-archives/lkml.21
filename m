Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642353;
	b=Egyh0htYFc0OycAs7295kBIu/1W+g7cjCk3jtn8W0bN90NxGueV33dIgoeh1Cf8zuGbf
	 Lh4mTtfQpSGxYDdrEYezcrwcS0dS4BpWiVzbth3rM2CFRiYr2DQXANCOHFxC5xWW0FuwD
	 TB7xPQSX+w4Z5KDgkKsm4rgLtvLi13aGZhGFDxppVmVHSSvhdd/UBeDnVUr4Ykp8kRnlw
	 6YpCNx6dDMEzFt92wd+Y3oQWyVZviujWwzeRnexqU75AuS4gNqSW/PDgRH5Kkwco/FWmW
	 Mh6/uQiixputrPaFr/KJPwEROqahTNqH7oMFJ6aY9PM0dcjRos6oiGa+VJivZO2B2eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject;
	bh=J9eotcsp1eLrSt/E0NGspus3JR7Feqh3Myyf/UbkeiQ=;
	b=pRC7dpzmoSJ6YhkO9be6ETQHqWLaWX9UZuFJLkqnlVNgkE/SQhcGChQvkN8mcd02aIQj
	 N5kYVY/XmCRQTWFhv4JA368xUntbSa4iqSElz8sFkYFLn3ATllPS35TEFK0VliU+Yy3RC
	 BxfYHPZBVWa54iqB8aLSOnbq/I4/TXwbcSwHvv+t7kNIdpSEvqkKi3j7gl7HlncJmlexO
	 y3kBsIAQ890Kk5l4T5mBV32WvZzqzHNFfklickL1bT40GuBNHr2LwglDZ0qo2QojdynYv
	 TeA6Dsbn2NibHjc/gFJCLKZi/h1XwvkcJ2+2WnNOEGMouRZiMSEfSg1cNstRfd/+xsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=aVbD6NRW;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE1C606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACE1C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=aVbD6NRW
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-389c0b3ede3so555963eec.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798642352; x=1799247152; darn=vger.kernel.org;
        h=subject:cc:to:from:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J9eotcsp1eLrSt/E0NGspus3JR7Feqh3Myyf/UbkeiQ=;
        b=aVbD6NRWX5FJrm27eVe2e1A8uwzHlke+RW4HLYJxJYq7fYbbekfl7l9gtCuybqCWVC
         51V+0d+2EiYFMDjq41h8wjoLSzjhVohKXb3FNUJoSmizqykJmJ0DSfS4a9nGej2R3RgJ
         zuI+/wUSON4AMdRhxChIEX1p3DQHHPKloWbF3f0yHU+0P2z9vxxpvGbYrBKq87NS4ec6
         FQjFLGunsZu/FncrftXUEhmPBbp4vsIOWSxwJGYUaya+kSQVW0nFFzyd1tmMAWLUmNxy
         u3LmQRsf8Fbow+ji7fF8iJSpM4ALaSTdfyz07qHxEa/ukwy9POsp0HjROVafISV2PSGv
         ja+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798642352; x=1799247152;
        h=subject:cc:to:from:date:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J9eotcsp1eLrSt/E0NGspus3JR7Feqh3Myyf/UbkeiQ=;
        b=Rhb+ajMbdp2t86GkHLRFEUSPeA8RgkNk7n3tz7TuC3R8GJ8vswmjIjfgRSYCSsjuEE
         Tm58HvQ+oFN1ZYjqcfsYc0d56GxhAz9tPqVJOUvZn19BlmYBqDvnac0U3hQ4tCMmOdqX
         LaWZFaIv56QozsVZxKA+uiM0JX2/LS5Y8/rViRx0q4EMtqEUc+qTPSVCNWe1j7qj7Xdp
         P0HmvxCd+UVv40vXCQkiNMCRU+toM+SptbyHgjEqRQV7rJKR08jklRJ0IHUOQl5mb2Fj
         +kQFruGo3TMfoRtwNhHfH91Nxx46LnHBRu5mJU9A4FiH0NuIxBkGj+WIGo1vPCWuBESd
         222g==
X-Gm-Message-State: AB4q+uGxIMs+8lTnbdIuK2I9k5LdzQdiyVTTATD3eCf+qfJteub5rt6A
	r/qhPLMdXUDwMrq0uJE1tVLL5GKSVxbndIJ8oxd+IBSMikYGXieuH6KJY/u+FhnlPDzkTZzgjix
	s6iWm1baWl4c=
X-Gm-Gg: AZFdTZeyoojmJ9TRLrGyi4plAwg3/z1W3ECXvcyMBHm95KMClQBaJtlTLY930IjzcVp
	gG/uRDTUwdhTuzoopfHAcVlsh8MvNYtdMMRh++6qM4eTeTaEl1Jvym1CNnKy4lHzvBmgqRttBLD
	khx0VFTS/wC/jhD72/6VcdKmyZQEgjrQdmG7MBPxrYR1Q2Bg0qhEebINdexs2dyAZ5OLTg5JPVl
	s4QRQLQGdSW4DVAEMWiyB6PTO7tyJLy8hoWJm4Dhhmi9tkgmnhpHEX0Ps+qw/cWlXfk/78BamSD
	H0oMpuNTvrmWR3rPqRLrMpxLFPTaDrK1LFfaIi+P9q5ZWqNks2+hE57CTAeJOvoy9x791WRqS5x
	xPzY5vNbrSycLfvs8FcJiWrk3QptpzGaodTyEMzBk8YcJo4fO3Do1AFD2sYWqcgd3S8LKTrTwAQ
	UlM1tU2yXOvhm9FM0o2pZjCMBB88pu5qHdeRZAzIQGKNJI3S/5mPmkn4tfHNR3RAva8nMAZKlYC
	M+w5SfySD55nRWVnhotiFijYVoQKVqWpcFQ9/n1dbp81E7vwibsUKvQQKbwF7R9931iPkXQ9R5A
	Gia0d5PCdzefeAbnUDXn7iFeLHXvDPI=
X-Received: by 2002:a05:701a:cc44:20b0:1c4:52cd:f665 with SMTP id a92af1059eb24-1c9b78e6684mr35013194c88.2.1798642351391;
        Wed, 30 Dec 2026 06:52:31 -0800 (PST)
Received: from 20-uevent-helper-rewrite.eml ([2607:fb91:4185:7cd1:5f20:2b64:a0bc:3a59])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm96792830c88.15.2026.12.30.06.52.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:52:31 -0800 (PST)
Message-ID: <6b351aaf.c1436019.35ea36.0e9e@mx.google.com>
Date: Wed, 30 Dec 2026 06:52:31 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: "Andrew Morton" <akpm@linux-foundation.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, "Danilo Krummrich" <dakr@kernel.org>,
 "Johan Hovold" <johan@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev
Subject: [BUG] kobject: uevent helper can execute with a mixed pathname
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hello,

We have identified a race in the uevent helper path with
CONFIG_UEVENT_HELPER enabled. Changing the helper path while a uevent is
handled can execute the helper with a mixed pathname.

init_uevent_argv() stores the global uevent_helper array itself as
argv[0], and kobject_uevent_env() passes it as the helper path,
without copying it or holding a lock. uevent_helper_store() copies
a new path into that same array, and the kernel.hotplug handler
rewrites it in place as well. The helper thread only copies the
path later, when it execs, so a rewrite overlapping that copy can
produce a path from both the old and the new settings.

  T1: uevent trigger                    T2: write uevent_helper
    |                                       |
    |-- init_uevent_argv()                  |
    |   argv[0] = uevent_helper             |
    |   helper thread:                      |
    |   copied_path[first] =                |
    |     uevent_helper[first]              |
    |                                       |
    |                                       |-- uevent_helper_store():
    |                                       |   uevent_helper[...] =
    |                                       |     new bytes, in place
    |                                       |
    |-- helper thread:                      |
    |   copied_path[rest] =                 |
    |     uevent_helper[rest]               |

The copied path can mix old and new bytes.

We reproduced the issue on v7.4 (87b69755cfd3) using x86_64 KVM guests.
On v7.4, 1,262 of 81,193 helper executions used a mixed pathname in 60
seconds. With the writes and triggers serialized, none of 2,892 executions
used a mixed pathname.

[   52.952573][ T5047] BUG: KCSAN: data-race in kobject_uevent_env / uevent_helper_store
[   52.952581][ T5047] 
[   52.952584][ T5047] read to 0xffffffff8b4f9a50 of 1 bytes by task 5048 on cpu 1:
[   52.952589][ T5047]  kobject_uevent_env+0x4a9/0x8a0
[   52.952596][ T5047]  kobject_synth_uevent+0x403/0x810
[   52.952601][ T5047]  uevent_store+0x30/0xa0
[   52.952608][ T5047]  dev_attr_store+0x54/0x80
[   52.952614][ T5047]  sysfs_kf_write+0x14f/0x190
[   52.952621][ T5047]  kernfs_fop_write_iter+0x2dd/0x3e0
[   52.952628][ T5047]  vfs_write+0x775/0x800
[   52.952634][ T5047]  ksys_write+0xe9/0x1b0
[   52.952641][ T5047]  __x64_sys_write+0x4a/0x60
[   52.952647][ T5047]  x64_sys_call+0x1565/0x2660
[   52.952654][ T5047]  do_syscall_64+0x171/0x590
[   52.952661][ T5047]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   52.952667][ T5047] 
[   52.952669][ T5047] write to 0xffffffff8b4f9a50 of 57 bytes by task 5047 on cpu 3:
[   52.952674][ T5047]  uevent_helper_store+0x61/0xf0
[   52.952680][ T5047]  kobj_attr_store+0x54/0x80
[   52.952685][ T5047]  sysfs_kf_write+0x14f/0x190
[   52.952691][ T5047]  kernfs_fop_write_iter+0x2dd/0x3e0
[   52.952697][ T5047]  vfs_write+0x775/0x800
[   52.952703][ T5047]  ksys_write+0xe9/0x1b0
[   52.952709][ T5047]  __x64_sys_write+0x4a/0x60
[   52.952715][ T5047]  x64_sys_call+0x1565/0x2660
[   52.952721][ T5047]  do_syscall_64+0x171/0x590
[   52.952728][ T5047]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   52.952733][ T5047] 
[   52.952734][ T5047] Reported by Kernel Concurrency Sanitizer on:
[   52.952739][ T5047] CPU: 3 UID: 0 PID: 5047 Comm: uevent-helper-r Not tainted 7.4.0 #1 PREEMPT(full) 
[   52.952747][ T5047] Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014

Could you please confirm this finding in the uevent helper?

Thank you,
Rahul Priolkar
