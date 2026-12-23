Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048352;
	b=07LWD6gerlNVpVmfXZBkVKo87XKdTBL/AAb4+C7mzNhKyIxVJztipCfnSFM13KIZhEL7
	 A9aR+nupDviYcpRnyTtFoaOsH5Hb/dNg2soir8raH72iYKyHfhe+ws3CNMriI2b6CpBnx
	 bstPGi31l/bUZRL1CxsP1tfemZMdfEKLVrwpLLGrhYCXyjhQ9NPhPst+VKAc343tXojHK
	 uPo6DUDRosOrw2yotsz839wFjb4Ro/8dxwLjRX4F9rJRaM624SHwT4tR23wJYDcI/aWiW
	 aM+grk5Hukd8/ni0ZMJCanc2NIVoiWUhNpLypgDRLws7uJmx3n0Bgmwl8mUmJmKw2yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=e49fu7t0ObDlO530Hxk6C7J6rtwuvU2/lbaHMpAw78U=;
	b=UyLeeIrKDV0VQt8pB+v4xZixRH80X4cCEty1UU0dusFkQagQIyjuEbFqQxJ6yx4113PJ
	 /D4k7HajKhExeh/6/o72gOR9J9Q+xKekrtKE12+6DdiMnsCJoQ4XpXcfr3ifEXw85ZFgq
	 ldlPZn04P+qNGnfMsqfOvbZbc05c1oLeCg0BnJdbNi4ik3Nf5y785t2Y73Bg7NGd4Z8Jx
	 WxGRgV2BeoanpGAlr/bEbFo/4XiH5NHfdJWYfKOLV4Wjwp1gkzGfdDSHlj8yyhoJUenPR
	 XmwF3I2Uz+WQfPFytMcmtOTU3dZrqm16FW0pD+x+mbzga7DQAd4K90tUNoZhlMMcUrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PPmhY70s;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C7A606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C7A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PPmhY70s
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso16483555e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798048350; x=1798653150; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e49fu7t0ObDlO530Hxk6C7J6rtwuvU2/lbaHMpAw78U=;
        b=PPmhY70s16SuBrQpjl/XJ+FM99q2UsT20TOk6szLxBHOMY9AejQnvDjWj0d3p8gjOW
         wfXhtkMm1I+ViSkO8PpqtkebRRbrRpm++NgLH/C0Zkie1ubt7WpXI8jnvknaG22wsVPV
         ani5v0GQopNYWIjmQDsmkFpAjqH3B6D4vALZzv/7wKBXlhYdDV+e/AlZTdgCxWpdTOUz
         SDHSkOzdVAEHc5072tVrnXAMHn8nTdmV/tMqfgY8dvTI2f7Z+KTl4ce7xZLLRFw0pCgx
         2HhYyN2cjGa0xEo7Ws468wJpOwvQFIr3PneseXLbRSNNcxnEezjEGhuB9FUJQd7rdkE3
         lj+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048350; x=1798653150;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e49fu7t0ObDlO530Hxk6C7J6rtwuvU2/lbaHMpAw78U=;
        b=bOwONbEZp3Pne9f0+si8+LkzB4nUSZ+AMDGt85noL7IVAm4Z/CW0vEkSsDW/UEBwU+
         uoamWXhsTI02nbPtpC+1S5E10F9Ne7dAQOJNbDSJMnGfYhtmLeBxddukq2B+hxnm531A
         Ktq+VxRxfRPaBWj4oX09ABFZRxbyrprB58BMUo8+xNLGfxB02u4IQgq5RPT2tG9ALv/8
         7D8K+yZL4CWzlfwLKf4n36QfXWZXk/8geF1DJ2247XJQBSXLxo38brHxh62F0znQDojp
         k9LAcV1M5bNQ0PqIRRjmhgvy7sqmb+3OnGrsT/om5Vj4vWbd2NkUBRcU/i6ZfAkC2fwM
         vXxg==
X-Forwarded-Encrypted: i=1; AL+hErHIKsx5TzASOpZrO1p0VuPOQFcmACFLPYu68Kb2bB5xBsEsLCyWjke42N4XbNLRrzxdpbRSS+o1gm+YGaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZbP1cXmpXQgxgdr+JCGKpy5xGh24GZaFh2ZJoVDOGjZLdgfGF
	egXpBQtaM1WdtPqiIrB2y59szVYn++Q/0zDo6F14XGwTN/N/FrZycHGbNNlKPuH69xg=
X-Gm-Gg: AZFdTZc9a24EvaDL+zJztmP34Y8beouLOxH0A/c1vLMeKdNOzFriiUC6zKNquEJN4v8
	QZojVaYwCFt2pmmRwPDP8UrjTvVDaKtb/F/qzKH+S+Da/K4rUvSiuMDEFLRNo6u6hzHstVMQDyl
	aTPC6JkjkVQQZAGQHlNKLTOmEJ2g8bkinQiEnNFE6SEFquOLjrxY8gW85vYPd8c9OMAZqEX+HdO
	d5nSgDuMDG6PCD/l+AFbE9r/dWSZG6Ww03Jz3zjmfIeKNURbM2HeK1UpEhNBao8yPDIHNsSY5+Y
	HlnnaRYozPFI5g2H4D6vZAoXWjuvTA7CJWasASWKs6uVGAqeL0UjQf9LVmNlLPB4gBH1Wfg/klH
	tvSW2Ba+sKPBExLa5A6NtJ6ZXUt0d+5cdbv49RYW5TjoJUNKdfQKWIhfA2wQgsuYZyLdaU7pDo4
	E2PEpBFh+sOu9sEAg2QsdCJUphJ3RFIXEBa/jQoC3aOlgXjBUB2Ki7sicxwon21irPFdz2eJY/Z
	enAm5NOjsvykDagw/fS6oPmE4acDZE7njJ3/bQSkiQDUDDgHceGpLg7Mm77DZg6eMyuVUz6DXjt
	wIZZbQqGs4oEtnLPlAYAteK2KVaCyCxoDo3YvCH+6d2E7XsISsGKOTLnidwurSq5Z9QvJr9dbA=
	=
X-Received: by 2002:a05:600c:5246:b0:4bd:c0ee:2050 with SMTP id 5b1f17b1804b1-4bdcf8e35ffmr111010495e9.28.1798048349946;
        Wed, 23 Dec 2026 09:52:29 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm391245755e9.7.2026.12.23.09.52.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:52:29 -0800 (PST)
Date: Wed, 23 Dec 2026 18:52:27 +0100
From: Petr Mladek <pmladek@suse.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	John Ogness <john.ogness@linutronix.de>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Peter Zijlstra <peterz@infradead.org>, printk@lists.linux.dev,
	linux-kernel@vger.kernel.org, Kees Cook <kees@kernel.org>
Subject: [GIT PULL] printk for 7.5 without the controversial changes
Message-ID: <aywKW2RlP7DJ-Sdu@pathway.suse.cz>
References: <ayqzfj2Z0jcme4Y4@pathway.suse.cz>
 <CAHk-=wgOs=mO_zSA3PH9sgFwh1jmw=Xn=wkjOpd=R3o0=d6jtA@mail.gmail.com>
 <ayvkYvMHUaXayMX8@pathway.suse.cz>
 <CAHk-=wji=o8Sbx+JgFa+yjBAT+9uPttJFYE3OE9zvUW7hzrmnw@mail.gmail.com>
 <aywHlyeD69f-XJBt@pathway.suse.cz>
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
In-Reply-To: <aywHlyeD69f-XJBt@pathway.suse.cz>

Hi Linus,

please pull the latest printk changes, without the controversial
vsprintf-kallsyms topic branch, from

  git://git.kernel.org/pub/scm/linux/kernel/git/printk/linux.git tags/printk-for-7.5-without-vsprintf-kallsyms

================================================================

- Preserve the sign of seconds in %ptSp

- Prevent infinite spinning for nbcon context under port lock

- Print irqtrace events in emergency section only from lockdep

- Do not skip entries on page border in printk index

- Code and documentation cleanup

----------------------------------------------------------------
Avi Weiss (1):
      printk: Fix skipped entries after index iterator restart

Breno Leitao (1):
      lockdep: Move the emergency section out of print_irqtrace_events()

Chris Down (2):
      docs: filesystems: proc: Document the nbcon flag in /proc/consoles
      docs: filesystems: proc: Clarify the p flag in /proc/consoles

Eliav Farber (1):
      serial: core: Don't spin for nbcon ownership with the port lock held

Hungyu Lin (1):
      lib/vsprintf: Preserve the sign of seconds in %ptSp

Nguyen Ngoc Thang (1):
      printk: annotate the intentional data race on the data block id

Petr Mladek (1):
      Merge branch 'for-7.5-uart-lock-fix' into for-linus

Safocl Stollmannovic (1):
      printk: fix duplicate extern declarations

Zhu Jun (1):
      printk: ringbuffer: Annotate speculative record reads

 Documentation/filesystems/proc.rst |  7 ++++---
 include/linux/printk.h             |  6 +++---
 include/linux/serial_core.h        | 38 ++++++++++++++++++++++++--------------
 kernel/locking/lockdep.c           |  9 ++++-----
 kernel/printk/index.c              |  2 +-
 kernel/printk/printk_ringbuffer.c  | 28 ++++++++++++++++++----------
 lib/tests/printf_kunit.c           | 15 +++++++++++++++
 lib/vsprintf.c                     |  9 ++++++++-
 8 files changed, 77 insertions(+), 37 deletions(-)
