Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.208.142.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283813;
	b=A+F01/PBRY74RWy+uvDTmTZNtMZlHMxZLqNWHtDbDBsOgiAEBMyV6IpQ5/bKQppcEdYn
	 KOMj99x43U16Fk6toe2lGCby7TLOo9FHPLhkL3bQlFwTs0M3wx1tXvPuVb751p/KbKkmV
	 yninOipsh6H5NGSoTNiPm5JJowu4swZ2I7M8B/I3Nu+Yu5Ba+uKkwRn+7Eq78wRyNEpLI
	 VVKVSNj5qve/DIrmZuN/lCys0Egy5e2q3AkZwzvUvxqHJsdfMoWeI9IN1BkTej6X/bqC6
	 ragNua7NUBpR3yOOiQRjhsuCtiF8VaOTVpWHMrduZPUxvFQP2ODyni1TenBMmm7ntSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283813;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Developer-Signature:X-Developer-Key;
	bh=u5wlPy2sOMfpPnE8V1BxnI+diKC/+Pizjz+Z3qVC0LQ=;
	b=W7iu1sTsVrhDAEsaBr3NaTVPWGxctDwNA9hav16+qTFL15doMSTpwJDnHz8/R13rL52e
	 XU0hYOETgOcznxOMzqAL5SRPmzEe9Fu+Vkyx2ukBp/BW3yZAdgYmsyRRG/HsvS5c8KrCl
	 ZYoYFZZJInFiCkrhHf6q8HqQKy11CoSbo66cck8HnBCVBWuWX7lF3mss2LlSrntuPPbXB
	 GLQcjaYj+Ucke46OPr4DMu/bQtbTCPDxnPhUzmzUqLd3Q5IiVeW9KAFrQThGbr6H3k9YH
	 uc20menXDfl3UObjfC9J/bI/3TMlXAAPFa3tF0EqVYzh1BCEa6GiHc259gxWy8kkOWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelriot.com;
	spf=pass smtp.mailfrom=kernelriot.com;
	dkim=pass header.d=kernelriot.com header.i=@kernelriot.com header.a=rsa-sha256 header.s=kr2026 header.b=X7b9Qfeu;
	arc=none smtp.remote-ip=74.208.142.49
Received: from mail.kernelriot.com (mail.kernelriot.com [74.208.142.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE70606A337
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE70606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernelriot.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelriot.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelriot.com header.i=@kernelriot.com header.a=rsa-sha256 header.s=kr2026 header.b=X7b9Qfeu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernelriot.com;
	s=kr2026; t=1797283805;
	bh=u5wlPy2sOMfpPnE8V1BxnI+diKC/+Pizjz+Z3qVC0LQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:From;
	b=X7b9QfeuXRve+5LcN99ZNBX+XghhxEPfaoEkC6nj12c2N3DIHHaNonfjR7BVu9Rhw
	 pM1NujZJknRP4BNSCmu/JkGOT95RGTEggGb0O0XPB0vlkXKpz6uyuQLcwcyQgVD66Q
	 36OPk50VJFxZkc/SghEY3Pr+S4UarxJ4FygliTaka7xKux1a1f0iCmYpQGwWti1hzT
	 DQiLE3+3GoY+AeN5a2vzAtjr/xsWk/6kHADjA5nMGZYPpS1BHVWJBP4RTjrPRTpHYu
	 BPTaYYlIEQaz0BZz030v2XNZ3rkXJkObJohJitsLNEhVpSVwUnJJpCftW9q88R6b/W
	 i/kcWhRw+cgKg==
Received: by mail.kernelriot.com (Postfix, from userid 995)
	id BBBE180060; Mon, 14 Dec 2026 21:30:05 +0000 (UTC)
From: Magnus Leatti <magnusleatti@kernelriot.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Borislav Petkov <bp@alien8.de>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Sohil Mehta <sohil.mehta@intel.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/microcode/intel: Add Broadwell-X to the old_microcode defines
Date: Mon, 14 Dec 2026 22:30:05 +0100
Message-ID: <20261214212939.793944-1-magnusleatti@kernelriot.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <3b699431-5233-4144-834b-4054cdd1a32b@intel.com>
References: <20261209193104.1251538-1-magnusleatti@kernelriot.com> <3b699431-5233-4144-834b-4054cdd1a32b@intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=504;
 i=magnusleatti@kernelriot.com; h=from:subject:message-id;
 bh=u5wlPy2sOMfpPnE8V1BxnI+diKC/+Pizjz+Z3qVC0LQ=;
 b=owEBbQKS/ZANAwAKAcuwmeoEBWMmAcsmYgBrIF/d7rV9wZR3cwil24hxSSJQfBce5GSWlVr0U
 2zeV0bZzwCJAjMEAAEKAB0WIQSpvRh1Zlwbry2JERXLsJnqBAVjJgUCayBf3QAKCRDLsJnqBAVj
 JurXD/4sARldYtsnQTeoET5qHAjH4LK0uJsIBpwc8fv3i7Wqhy2T5731bo1RQay5wD+Dwi968oI
 Z1Ri2PZC7MzOTb5zbPyhQYUyPsB9Y685UshZ9oNJ2BzbXbj5KJW6dCHLeY2wwkCsBeavMt4PR+q
 5n3dd7CzGor3YF3oFJ86RD6qLrD3PkXph6yU3p210KinelUTpmt6qEAARWk0BTJWwmPQ38JWuVN
 t95lsqeC742GskGDqjIVOcy8ngC+FCg52TwEq4eNNRABqmcZu4g216KqUnfUVnD7Wbf8rvmUwsw
 hkOefilvBedVNaKP4r2He75ABGFkJAY7Jp/wfsU7Kw6CgePbYM0kXEYGb46dJ1aF1H5Wbqncr0h
 boRVezc4HZclgaAoGTdW388hCXNiDKv9KbS+n1b0Cgv0WqshWHsTTWY+81S1rDzlzu3qkfFSGnQ
 mDFZlIATzulmXYlrj4AdhQFSg4EVws0wSxiQFWWRnVmrevDTz7otXJrfX9o12n6m1WkkUjrH+Yy
 T8mV5x2BuB4KI3H7UZ/Rr0I0YQ89g/1HrPdO0Fosj0RXlQnuvdjM2LyteEwLQgG+Q++GX85Sp7y
 YhMAefuxjhoaFzARYlAA7JeYHvqvbb/sDOxdCZJHONnoETtW1yDT15sInULsCYBKSdMeU7dejum
 w9UiUwtLS5uUNzA==
X-Developer-Key: i=magnusleatti@kernelriot.com; a=openpgp;
 fpr=A9BD1875665C1BAF2D891115CBB099EA04056326

On 12/14/26 11:39, Dave Hansen wrote:
> <sigh>
>
> We should probably teach the script to recurse.

Hi Dave!

Thanks for taking it, and for cleaning up the changelog XD~

Do you want me to do the script patch? Hmm... I am afraid plain
recursion would pick up the README, license, and the
linux-kernel-patches directory in Intel's repo... so I'd only take
files named like microcode images (06-4f-01 and so on).

I can do it this week, TBH, your call.

Have a wonderful Monday!

Magnus
