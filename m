Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146690;
	b=UsKhQlqBo2XZAK7VhOISNzDgj3b2f7nnX5P3MVSPAcsVYJ09OoUjO7bGDi8YLG51tQVk
	 T1Dl+usTGJ8exU7P2QCr6jV9BC2x+rpQH/+s0G99/SUlOnccd2O68sGBfsAMxwj/RuhNb
	 OkgwyIxsl0laXOUej9YISJXEuH71wokpDsXGSgB94Ig8TO1hNaXOLBxqnh7aPyt1MktSd
	 x2PKDgCEE3sP7W1sPqNPXdY6UR20D5IbuulcSg2lVHyEMOaqvz0pQzDst5TWOdQbKm79S
	 4gZu2zSTzHe12cG6ESqTJ9ba0z2iySMlwjNSH006TLbcuC9o9cGSxuR9Oh4RymTL7+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0AL6ZQCUH/L2jkVoV52AoYh+4rhxJBENMyCAlZbVPBs=;
	b=z/v3n3kdatliAKfSEsA6OD6j0MqKxbUTqf82Hdumb8XEptFNLeVAscM5SVlfoZeCcERT
	 4KiWzSsZGmzftalwq5cCc74nkYt6Kob9d+qFy8lZ+re4bfwGblB0z+Obsn9ZNm2cZW3mT
	 KlPNwxWjMMzIoy38zFz4V/xDPlDM+gEZPI5QHigaj8XVjZxkapcpOTEnl3Fi2iMI6eON+
	 flAeGat5ma0fRuqd2AG3gCObfDc4vetajfHBHTqESP5d36DZmF7lqU7cjT8EJKLC/C/I7
	 FSXEHgbxNo8jHyUjR/ljuGRN7E1NjIgIN26VmchDpwKP5wa+4dd1iRSGk28qtVtt3yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="oKRV/YhK";
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A434606A337
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A434606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oKRV/YhK
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-384c78aa0dbso14729613eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796146690; x=1796751490; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0AL6ZQCUH/L2jkVoV52AoYh+4rhxJBENMyCAlZbVPBs=;
        b=oKRV/YhKQuWlf5eTa9MK40ysosqnwvKOWEPcjMUGKqgEgROctoBigmeUUPDtRsJPWl
         COwSlZAzea6kmMPWlTTa3CQ8fX76KQA5DeQkKfwz95SNsD4Wghl0e+kB+Pz5TPj2cOFx
         oaWPtqHEz5KUKkVHSyh+al5QoJvgJiLKY9PkRmNA+qdPSBNZrQ8ZqvjNb2CUU7W8n0ZU
         iNy1AOmz+QNgBbsBwrPRYZbp5+ZUz+M/GOgrP8DyTU0XoP7TVLtCqcYtz89+w3c4/RzU
         b40W/vN8TuAwycnwaIySc8XsESl89Q2DOly4q9ANngbJh1EZeA8PBmWn2qrd7gKheDo9
         uXVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146690; x=1796751490;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0AL6ZQCUH/L2jkVoV52AoYh+4rhxJBENMyCAlZbVPBs=;
        b=Br9Av34msy43cbFbZCAu9XAI/NkSA1vHVhF+DmWaRmUhbpjBCbHKJ4nwQ8BJBQEgqL
         8dvEyW7+I7EwCGOk2JRT7YiTiLleZg/Sy7Jtdwmh3gbLfDD5Xl8X4+zMAmSirbZlG5BK
         dxON74Z6eE7tRRtKtH6ci/HwYBnRgMxaVvTFDLokw5ey2vhYYUldJuchOmXw6oRcTlmS
         TTL8m38Ou+q0wGD8g9eISMEeO2eHd3s91D0sOoznmpZHh/fSEMVOkuJ7Mnk+T8CpIv7T
         ObZT6m3fJ+1o3cNlcJ8rbWBj4srEo8G4JGgPicCzEJDnmF+cMdhXWEZ2hJbnrpAHx4c+
         r9iw==
X-Forwarded-Encrypted: i=1; AL+hErED8rhmceRmWqukO19tGPYPsw75QzViEkDvCiSwNnDJAOavrDw/DrNmSzwGA9aWGVVNg7xDV/G9k2dh2gE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9k/wx4Tcso5fWO5Yqot1n9vmm/aozsadqhUEMQbHZqFAdYkKme
	4pZRNg5gKevfYjSm6kDg+16mJVTN7hFd9D5gw0FQMz9zrLd1CAAWFckWIdA1fB+yBtSXnOxrwix
	t6607ANMhdA==
X-Received: from dyjk39.prod.google.com ([2002:a05:7300:2727:b0:386:f19c:18bb])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:69d4:b0:386:5adb:ac25
 with SMTP id 5a478bee46e88-3865adbb1d2mr29745323eec.22.1796146689394; Tue, 01
 Dec 2026 09:38:09 -0800 (PST)
Date: Tue,  1 Dec 2026 09:38:07 -0800
In-Reply-To: <CADvbK_dWxgqXMjEpAO420-E=d=0HH=jGpef0XL3GHSq0By5dmg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119170342.1508789-1-irogers@google.com> <CADvbK_fM=xmwthLnz=j7YqRghc6ncDo8ESVYgWYeR0t_Byubhg@mail.gmail.com>
 <willemb.10dbd5ae83053@google.com> <CADvbK_dWxgqXMjEpAO420-E=d=0HH=jGpef0XL3GHSq0By5dmg@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201173807.1423448-1-irogers@google.com>
Subject: Re: [PATCH net] sctp: initialize new_value in custom proc_dointvec
 sysctl handlers
From: Ian Rogers <irogers@google.com>
To: Xin Long <lucien.xin@gmail.com>
Cc: willemb@google.com, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, Nov 26, 2026 at 2:17 PM Xin Long <lucien.xin@gmail.com> wrote:
>
> On Wed, Nov 25, 2026 at 8:43 PM <willemb@google.com> wrote:
> >
> > Returning early on reads (`if (!write) return proc_dointvec(ctl, write,
> > buffer, lenp, ppos);`), initializing `old_value = READ_ONCE(...)` /
> > `new_value = old_value` unconditionally on the write path (keeping Clang's
> > -Wconditional-uninitialized happy), and gating the commit block on
> > `new_value != old_value` with WRITE_ONCE() avoids both the data race and
> > stale writebacks on ignored writes.
> Right.
>
> I think you can replace proc_sctp_do_rto_min() and proc_sctp_do_rto_max()
> with proc_dointvec_minmax().
>
> Then apply Willem's suggestion only to proc_sctp_do_auth() and
> proc_sctp_do_probe_interval().
[...]
> With sctp_sysctl_mutex, we don't need the extra old_value variable, unlike
> in proc_sctp_do_auth() and proc_sctp_do_probe_interval() above.

Thanks both for the thorough review! I've updated the patch to replace
proc_sctp_do_rto_min() and proc_sctp_do_rto_max() with
proc_dointvec_minmax(), apply the early !write return + READ_ONCE() /
WRITE_ONCE() + new_value != old_value check to proc_sctp_do_auth() and
proc_sctp_do_probe_interval(), and hold sctp_sysctl_mutex across
new_value initialization and proc_dointvec() in proc_sctp_do_udp_port().

I also reproduced the unpatched stack corruption/-EINVAL in QEMU with
CONFIG_INIT_STACK_NONE=y and verified the fix under
CONFIG_KCSAN_STRICT=y, CONFIG_PROVE_LOCKING=y, and
tools/testing/selftests/net/sctp_vrf.sh. I'll send v2 shortly.

Thanks,
Ian

pw-bot: cr
