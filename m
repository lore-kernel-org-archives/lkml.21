Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641708;
	b=H602S97RzGyTf1Q+qJ9TJqJgjkh6LThk2u/soBYakl2Cm2WuO6VaAceNlAdYi/oIv/K6
	 g5W6T46juswxDzSmDoRHKwMXVNuOm+6W3E9ta0HvHoiGeGykpXsPBibLxEFjBOtAQ+4wx
	 dZplj3BpdcCIDGYYwaHs4dqc9ItFfrswquoDj4a3s1Hlq3mYncseDtKYR+9qCo+4BmARK
	 DaLsAdGhhxmhGqCaP1Qe1ixgUXqeDY7eXBSpEKO/9vjph45PqIpfvzBZES9zoze/G4y7C
	 U+YNsfmJOtQv3m4ACHQjD8/tLodk4puJLAnoB1fvZ3YoE2bS0gGXTNdfKxHfVXK89Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject;
	bh=rutA3X2ZYHOPvQGeVILed2H3dbDyAOylkIiCPR8tPig=;
	b=SuuwT5PmQpspzqaNbAKAa56tYRNpRokMWSOqVZ0pyw/eit+chBy/C2K8gPaITJLY5mNS
	 pe+eilGealP1xfB9B9xPbyqo0iJ6kq9aDIpy8f/C+6pEGA4jWtfETTc1Ie4bTiKjkjZwj
	 leObEr9wQAXSQEnR4Rv32cHG9MxGSxJjXMyXLHEC6cV7Y9KyQ7oKkzYZQ8641GnIhXWSL
	 Xcr76WFZqjLlg5FZx5G/69w4PnaabA1vbWkKVjKr7/ROnnWx0jOZcc1lIrZbPJPIJv1Bs
	 Qzo/dTibLCYUNR07CeqFTYXphY8tlnars6D4tsRdXxk8lE122QlPcg3xNvO3qDMwp8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=RouAEfwO;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32391606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32391606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=RouAEfwO
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3875618ad88so705549eec.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798641707; x=1799246507; darn=vger.kernel.org;
        h=subject:cc:to:from:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rutA3X2ZYHOPvQGeVILed2H3dbDyAOylkIiCPR8tPig=;
        b=RouAEfwOHUGiFq5VgPnlL70MLmfZxnS9P3heoG0f/zrdTRM/pCfpAOZEcRYDjZFjVW
         YZ+Z+HKtV8/9IfA6oS7oeinQtZ+4BKLVopFRJ9929Bs7R+r2LZBXrOKd9PDtPh3GJZio
         znv1A5nexKGNYTsK8Y4wfXOLR6eR4lrd5amtZitQZAZqLl+rh0NlO4m1LETEOqlZLhkT
         FGPqb6RvLHhguHC8L/6zFrgCyZpSCXPRxdDzoO6kbSlOQZjKacIh5tDdLRO9pku1+alt
         fqh1t3lhCHGUtWOWwvq4hR2zrfkym+Gz8G2eD76r9eB+RmNWvptKhcGlTXUzIxSt/YAx
         +6+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641707; x=1799246507;
        h=subject:cc:to:from:date:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rutA3X2ZYHOPvQGeVILed2H3dbDyAOylkIiCPR8tPig=;
        b=v0syrNlg6t/GV3/Kj/nr/++tqgbpRKK32KKY/qUmI+D/fptOyW4MzAfiZh8GTt8cXP
         996bCF3NduzFM4mUb69qgTa9kD+odpIGeQ9UzNnI3EDnE58TWPaguoI8oEFxxdoqPy2e
         nbbjeu4XpY8ZtbHXnb4+EtECpEmQMoOxZwfN/rKP9r2C731n6mffBgIL5jfd1nIj/wAG
         KNhoQsV2paFDfBXxVssMkoRus9y9+/UZM3JndbxH1Ic1i1ItXynmnnmhFSErpz2vBAiu
         +e2uf+bhcHNS2SlRxAODNnA2si8ICdDBOVedyUAit2VVWmaGziEwvuoePvG5weoliSyx
         7YNw==
X-Forwarded-Encrypted: i=1; AL+hErHRiKodkocypkonngE58t4A7EG2Lzmv6l4/fcArg4NU/kQpE0jAfzSZ9uSGorGGTJP5GPwX6rpTAQreKFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU7UMj2OfH01fLm08H6+yOIluScgsOKghELOUb1n6oO1EQM7a9
	Do7GvVdfiE7ePu7l8CCfZhTciYbNZi7PKuY4zFNvREqoEO7llLk52JwYL4osGDNrcOgVt6nl2xM
	yNjaRYNkgfjg=
X-Gm-Gg: AZFdTZchJ7CM+2O+hV3v2VP+sTaF+gXVgDiZHqqecRYKNn8yx/gK5VLrRzhv9vbM4Xb
	th22JWAoYmcwyW4CT81jlfNqOsvToT0MeVELykglCnRFtR82OjDEc5aIzR8rGRvnzPhule03fxO
	vz9FS7mE1YpssjqY3acX1Kmn6qTN09MgRBoQgvvBXw5zftMnqPQSatA0MgHZFHyoXUcF0a9N52+
	xMzk+wBeOfQ6XWwQ1VU40o0IO88Egl6SvxoxpuxiWe1ctf9LIo0d56dcBp9zIKAjXo6U6LelYGy
	5RU9+tWc3Zmth6YA5p2ZWcoa8g/u84juwMXDuc7c/yrL1nMXHt3Hzf44RHG9k4rI/h5IDahNhLC
	YTU8C7fak2IpVBaaG3RzCJv0yeb6ge1AhcVDNd+8gTdmqSwhGRmrZ2o6vSxTu+QMgGtrsYnsqVF
	qa41nf9mGIPJ1aTXZ6rzje/P/sLI0hmfKbkSAewFKgiNI8y40gQiMNFk7Gbfg0AWHGktLVSsQDm
	7AsTwerpHbXMwpFuaVheK+D097+pWpCkF0jAQMWNAyDZ+qfgFZ88DTPsu+CBqr6+SfW2526tHCE
	zwGZRrt5VHjWA+Pwbz/k0dTz+7DYrO0=
X-Received: by 2002:a05:693c:87c2:10b0:38d:33a3:754b with SMTP id 5a478bee46e88-38d33a383edmr22531689eec.2.1798641707198;
        Wed, 30 Dec 2026 06:41:47 -0800 (PST)
Received: from 19-modprobe-path-rewrite.eml ([2607:fb91:4185:7cd1:5f20:2b64:a0bc:3a59])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm127710431eec.24.2026.12.30.06.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:41:46 -0800 (PST)
Message-ID: <6b35182a.4e338e4d.35c78d.1a08@mx.google.com>
Date: Wed, 30 Dec 2026 06:41:46 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: "Luis Chamberlain" <mcgrof@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Daniel Gomez" <da.gomez@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>,
 "Aaron Tomlin" <atomlin@atomlin.com>
Cc: linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [BUG] module: helper invocation can observe a mixed modprobe_path
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hello,

We have identified a race in the module helper path. A module request
overlapping a change to kernel.modprobe can invoke the helper with a
mixed pathname.

call_modprobe() stores the global modprobe_path array itself as
argv[0] and as the helper path, without copying it or holding a
lock. The kernel.modprobe handler, proc_dostring(), rewrites that
same array in place, byte by byte, and the helper thread only
copies the path later, when it execs. A rewrite overlapping that
copy can therefore leave the copied path with bytes from both the
old and the new settings.

  T1: request_module()               T2: write kernel.modprobe
    |                                    |
    |-- call_modprobe()                  |
    |   argv[0] = modprobe_path          |
    |   path = modprobe_path             |
    |   helper thread:                   |
    |   copied_path[first] =             |
    |     modprobe_path[first]           |
    |                                    |
    |                                    |-- proc_dostring():
    |                                    |   modprobe_path[...] =
    |                                    |     new bytes, in place
    |                                    |
    |-- helper thread:                   |
    |   copied_path[rest] =              |
    |     modprobe_path[rest]            |

The copied path can mix old and new bytes.

We reproduced the issue on v7.4 (87b69755cfd3) using x86_64 KVM guests.
On v7.4, 66 helper invocations used a mixed pathname in 60 seconds when
the two settings had the same length (55,558 helper triggers).

We found the following data race on v7.4:

[   18.931486][ T5049] BUG: KCSAN: data-race in __request_module / proc_dostring
[   18.931494][ T5049] 
[   18.931496][ T5049] write to 0xffffffff8ae28bf0 of 1 bytes by task 5045 on cpu 2:
[   18.931501][ T5049]  proc_dostring+0x2db/0x440
[   18.931507][ T5049]  proc_sys_call_handler+0x34f/0x580
[   18.931514][ T5049]  proc_sys_write+0x2c/0x40
[   18.931519][ T5049]  vfs_write+0x775/0x800
[   18.931525][ T5049]  ksys_write+0xe9/0x1b0
[   18.931531][ T5049]  __x64_sys_write+0x4a/0x60
[   18.931537][ T5049]  x64_sys_call+0x1565/0x2660
[   18.931543][ T5049]  do_syscall_64+0x171/0x590
[   18.931550][ T5049]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   18.931555][ T5049] 
[   18.931556][ T5049] read (reordered) to 0xffffffff8ae28bf0 of 1 bytes by task 5049 on cpu 3:
[   18.931561][ T5049]  __request_module+0x9c/0x4d0
[   18.931566][ T5049]  __sock_create+0x28e/0x7d0
[   18.931574][ T5049]  __sys_socket+0xb9/0x190
[   18.931580][ T5049]  __x64_sys_socket+0x49/0x60
[   18.931587][ T5049]  x64_sys_call+0x254e/0x2660
[   18.931593][ T5049]  do_syscall_64+0x171/0x590
[   18.931599][ T5049]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   18.931604][ T5049]   |
[   18.931604][ T5049]   +-> reordered to: __request_module+0xed/0x4d0
[   18.931609][ T5049] 
[   18.931610][ T5049] Reported by Kernel Concurrency Sanitizer on:
[   18.931614][ T5049] CPU: 3 UID: 0 PID: 5049 Comm: modprobe-path-r Not tainted 7.4.0 #1 PREEMPT(full) 
[   18.931621][ T5049] Hardware name: QEMU Ubuntu 26.04 PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1ubuntu1 04/01/2014

Could you please confirm this finding in the module helper?

Thank you,
Rahul Priolkar
