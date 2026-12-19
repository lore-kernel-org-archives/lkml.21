Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712481;
	b=uS2LlR4OwFWrGYtXWM/jASpId/F8FZtoI3diGo0gdg5wHNqcf8QaFEo8F6WVeL6uJJDS
	 y6DCYGllc0dkkBk8+VffrBn/4sAwYfv5uGeW/yHQvhKqyVYjKNxsiBsMj2nzR+fkDhiW/
	 /7IePKfhdLkJAFP87gsVEfrea5Cxh/7Veb9jCdCNzWMOEB1zoOh8SiJzyqC4bA0HUuDls
	 26xfKdfRLm4i79Qa1big3f8dJo+2m7PZza4V3CW/rwh4iN0B6eTBPZZsX/9E0Mj+JsJ8K
	 TLJx2AVGprWoXMU9/zT8PB/8NYywmUB3MHWxVJ3NHvMn4ni6QQViqIpXMzwtirKD25g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712481;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vnYxTyMwqBHQk4MF/2GGI4DOjV1yWRbpE7f1wtwGfnY=;
	b=2K8yuHgKHk8Hn9QQok8I3kXU/sWJEVHvpEvHUvTXTCfiO8VoaLXKeqvqSRlqVrN4ed7r
	 zEo6RABjLnT1AAzMSK8Pb5uiKyoR3PQSMImwHudbHoUyNhR25h7mJ4PGVNGVNzS8a2Zs3
	 0m+uydLKAkB98SgOIyMPZXI/H1BH43X7hJth1ptD5NRW4kYFi8CeFbd6twSPKzXcUulb7
	 +R2kvRbRXg4QiA1L39zZHxqDGED3Yq1aCnjNO1xiW7g0KV7EH5ZRFPR+Ktt2FpWOyz6SV
	 eNgbS0VeZtQUdgkS70JMZUSGpoj2oS2yESBIdYMNgCCnFocvxaGiMAQJ0MhYm5Yr5PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b="L/eDjhIT";
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195ED606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 195ED606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=L/eDjhIT
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id C172040E015B;
	Sat, 19 Dec 2026 20:34:38 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id EzGrxdsr1IsB; Sat, 19 Dec 2026 20:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797712475; bh=vnYxTyMwqBHQk4MF/2GGI4DOjV1yWRbpE7f1wtwGfnY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=L/eDjhITmts+9h+Qf373Karw0LkquT5y51kIto8jIpXQFSvDVr6jit3Ll0m8VI9c5
	 swd0Zr/YuBzlyPafhNtGw4Or3blWqYZjVYqhp+zqGidesE3a1kUIC/fOGNbNZb1IDz
	 /lRvc+t9kHAegzeu0XMoj1+BT+ylc0V++Z+Ce2mdUF4GUkJaj21dVrvNrSho0dJVLi
	 nYxHyzvsOH919nlEAoRLfLqC9njVb5OlOxAei9Jx9R+jSC8di6YWaDR2pdrO0BeASx
	 9MOO+nVHnDYHJ/JvlREvjtwxJji5iBNRa3kS0qKFj8/DK5FyCTehAiYGy1/OUrdXAx
	 rWBTKUaGH0ceuSvRL6UIJAcY+K2z7F3WIsYMn3yRrCZNj7EzuF93EuFaaohwhWUFCl
	 p04JBjG5Jz8dk05xKZn+lPmbqEVvGNNo9eNuIK2KnduQ4q6IrTL8MINu5yNPiVZ40H
	 zJaJK/6kmg2yaf8NYI/C1k/Q0Axf/NeIftJS70CF/XjZhp3jFwP1D1USVo0oHyiE4z
	 HD5fiReXH+X9msTTNJUmCSqQ4DOnOjTu/qkPkFeQmWf7AkO29o/ToTh+cTWaPNAwpR
	 1rCvSL5z1GAcs9Sy8jGBIrrMp6hxLH0xQufTpzmC47hW2RaJ24X15MvGb5eSRNwQvb
	 Skro8GNdX59zS0UhVsvtZrDY=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 12D7840E00C2;
	Sat, 19 Dec 2026 20:34:27 +0000 (UTC)
Date: Sat, 19 Dec 2026 12:34:24 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ingo Molnar <mingo@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	linux-kernel@vger.kernel.org,
	the arch/x86 maintainers <x86@kernel.org>,
	Peter Zijlstra <a.p.zijlstra@chello.nl>,
	Andrew Morton <akpm@linux-foundation.org>,
	Juergen Gross <jgross@suse.com>
Subject: Re: [GIT PULL] MSR API updates for v7.5
Message-ID: <20261219203424.GAaybqUHkemXYCnt9j@fat_crate.local>
References: <ayZOiyz0sN1rZINK@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ayZOiyz0sN1rZINK@gmail.com>

On Sat, Dec 19, 2026 at 10:29:47AM +0100, Ingo Molnar wrote:
> Which is due to the introduction of a new rdmsrq() use in linux-pm.
> The fix patch should be picked up when pulling the second one of
> the linux-pm and this tree.

There's also a conflict with x86/cache which is also easy:

diff --cc arch/x86/kernel/cpu/resctrl/rdtgroup.c
index 581a489d3e24,37f0b1f7fe4f..000000000000
--- a/arch/x86/kernel/cpu/resctrl/rdtgroup.c
+++ b/arch/x86/kernel/cpu/resctrl/rdtgroup.c
@@@ -96,7 -96,7 +96,7 @@@ void resctrl_arch_mon_event_config_read
                pr_warn_once("Invalid event id %d\n", config_info->evtid);
                return;
        }
-       rdmsrq(MSR_AMD64_EVT_CFG_BASE + index, msrval);
 -      msrval = rdmsrq(MSR_IA32_EVT_CFG_BASE + index);
++      msrval = rdmsrq(MSR_AMD64_EVT_CFG_BASE + index);
  
        /* Report only the valid event configuration bits */
        config_info->mon_config = msrval & MAX_EVT_CONFIG_BITS;

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
