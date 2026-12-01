Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115601;
	b=r1wFQPv4ixotnK3KFSg8Ox1oqWfjYl9s10zGyclcGhLx6l7fwJJcSI8EA0//UxZaOJf7
	 KmdTl8K0yrHd4+rF6qCpaIP/EhRs97s61k5GTLuz0AxbSkvXfX4ejkSNtV+JtPNtEVG4g
	 HzQ+677WYKpCTcUkVxdv2VlGg8DxXyVLKFTCn0kHN7a0P3WtP0AWDNmduJP9PntcbpVOV
	 shfAqf30HrKjoaZ+2q0zbdKWYL/HTgH6we8ZQ+/F/ucjMnHo6yuumhyuG3zesFs5IaI4A
	 UnrceQyEiDCemN89SprpRqqIAgDmjp0fn9JCd7i6Gus80/apNYPCtzylF0eCfgF3NqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115601;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=2M8Mah/duElVEOcWX4Tcs/86kVaA74PB6l/46hCYTeg=;
	b=oYo3w/1u/BZi37iMMPR9VRxrxy5hat6VS1vPEgfQv2kQ79nXQFBaiTYNRIc5eZf4D6Ks
	 odqBxSpruromYblpSLLahaJxDfjDv4WUiHn/HZ4xpnQ+FdH7qdPucroM79GJzcDicI/WH
	 4l//tE141H4iJufvhGlgiYPMqtam+rYmfXHeA5dHH4uyFo1a/xZLcFscStq6lEbFU2WG3
	 I9bygpK9hwzJrkkFAkC2jB9rilYZelhw/nfr8ynpq7OnojwX8J/qAXAwc4J2iqOfoWIO1
	 24wedR5N81RuNZinLmXQcaQaM7LvoGZ/Kk4ZTHx9N8kJne7Kzt9EE3B7HpyocxEH9sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=black-desk.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D97AA606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D97AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=black-desk.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c14f3dab0cso6666423e87.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:00:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115599; x=1796720399;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2M8Mah/duElVEOcWX4Tcs/86kVaA74PB6l/46hCYTeg=;
        b=ms/iIcHwE0tfXDrJHGzCAA5aBNTZMSDrc5ciPx8OpM9W2uu0tGBNY2OOFOn4SI+iKB
         exUx0keqdxt6XLjy5z50ZDFtc9El/4agcBHvNBpZav+K4lQRgax6oZVFOKEokcW8Qjdl
         +8RCajEh6DXwQKcwlhVxjE+w8uzzVuNbKu/DQPx7/LdVCumknEklIZOzLjagydu0SAvj
         YuvGadLl3YEu8JzsnIJiOa0eOMCd3gSxConOU5ywkEpGnQRYtNiQsUXfTao5F7K+fHVY
         h+cYWrHvKQfEFbPws3jS5HRJiglFxfXHturW20o4luOUeLLGu5i7Crb6Qf7c/D22wDDu
         SeaQ==
X-Forwarded-Encrypted: i=1; AL+hErHAwQO0mGaKEhD9+JFfEFqTtOEhsoQFBnofQTSIwhnfGSejmCV1sxieXYmSe7N3QKxk5pIW3ykx3fWGrcw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oiGEqf0h9JEpFD0MBFt5WoHAkxOHJWAV2ve27H5hzcPK4rytk
	ctBp08kjWYwbCLODrXu6lkpnf+vD+zKdHuuFORnsH5OX8a9bH82C4k88VGnH9hHrcEc=
X-Gm-Gg: AZFdTZdpegZHUZCb9hjJ529IGppBAVz22RfWZw/dguruX7LaadPDjMlkRT+WO2BMDG8
	Lz66fL89kckUBaj3ycQsWQFNRRtWclhooR23P3rs1RRaIOAEFKLXun8FaEerpSAJvuzToIb2z8c
	V+Dk1CSYArHHkqV3gF+svpMNj0yRCJ1e8xSxsKwd+kdV34fdonZz5k/hivdLDFyY5kWqy2uw8Ov
	AveHoSAcHvkNCuYqKZfvdw8Oqw9meIN9RXhQe2g6kY5DFVcNBzLm9axxKQ9IjA/htZeMbrkXOWo
	noluZokblpl3frZ0eylZtxqK125bgNlPvkL+zjxz5nDq/ZA/DUhlN7Pf3k862PtRi1a5E63zrtm
	4w+ebuH5QUO1oxDaV9TI3BxElGLqq7hkKKDojW5muPXu6s9Wi6cwtgNUbwStWsUOKx9I/wNxiFD
	AGCQv6PvvIkvUP9nYA3DQQIYUYoD71XuOwM5XKqC07Cahhswc/e1OatQwN3bitFoYLG37FZ4Yzp
	d4usOztJqwh2UHFIZC3C/uAR92u23+oY1MWRsDP6w/P7PEejOd/RSJGQVoDf9e8VJpc8iVHuNCN
	BX2NTkUuCtrqDnx5LLoH1BolqqyKiEeXA/WdK52Uy7qnHEbZ0hIFjaGv5Mq4COr0PlG3OEYljzR
	wViB8GBMA876SJyyq58RpTZkpb1128t3QKm86XEpZ/w==
X-Received: by 2002:a05:6512:1325:b0:5be:516f:1b4b with SMTP id 2adb3069b0e04-5c1bc8652a4mr10780108e87.28.1796115598767;
        Tue, 01 Dec 2026 00:59:58 -0800 (PST)
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com. [209.85.208.170])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd052d6bsm8831041e87.65.2026.12.01.00.59.57
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:59:58 -0800 (PST)
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ab3b29a298so95900601fa.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:59:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGLCEHbIfDkf4Un3eKwrRIbgeprZcsRcf8Fq1LZ3sdNWYpBVPRceZjZRAJBgIR7eTw3BgYzL7AhZ01rOXE=@vger.kernel.org
X-Received: by 2002:a05:6512:39cf:b0:5c0:1796:686 with SMTP id
 2adb3069b0e04-5c1bc716f16mr12214402e87.4.1796115597712; Tue, 01 Dec 2026
 00:59:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126045222.20770-1-dennylin0707@gmail.com>
In-Reply-To: <20261126045222.20770-1-dennylin0707@gmail.com>
From: Chen Linxuan <me@black-desk.cn>
Date: Tue, 1 Dec 2026 16:59:45 +0800
X-Gmail-Original-Message-ID: <CAC1kPDNf6CYcwJkQKtP2Rd3xy2MwCz9G-z6ay_GEXAOLK1iO8w@mail.gmail.com>
X-Gm-Features: Aa3M54p8dT4jgCghKKUmMkiBfS8u04tMz7KCSZg5-748QmnKhYd-ttX5MKjJBUQ
Message-ID: <CAC1kPDNf6CYcwJkQKtP2Rd3xy2MwCz9G-z6ay_GEXAOLK1iO8w@mail.gmail.com>
Subject: Re: [PATCH] proc: also check the opener's capability for
 oom_score_adj and oom_adj
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: akpm@linux-foundation.org, brauner@kernel.org, adobriyan@gmail.com, 
	jannh@google.com, oleg@redhat.com, jack@suse.cz, sforshee@kernel.org, 
	me@black-desk.cn, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Nov 26, 2026 at 04:52:22AM +0000, Hungyu Lin wrote:
> __set_oom_adj() checks CAP_SYS_RESOURCE against the task that calls
> write(). A task without the capability can open its own
> /proc/<pid>/oom_score_adj or /proc/<pid>/oom_adj and have a privileged
> process write to that file descriptor, for example a set-user-ID
> program that inherits it as standard output. The write then lowers the
> value below oom_score_adj_min, down to OOM_SCORE_ADJ_MIN, which the
> opener is not allowed to do.
>
> Require the capability from the opener of the file as well as from the
> writer: check file_ns_capable() in addition to capable().

LGTM. A few additional comments below.

On Thu, Nov 26, 2026 at 11:50:54AM +0100, Oleg Nesterov wrote:
> do we really need to keep the old capable(CAP_SYS_RESOURCE) check?
>
> If a privileged opener of /proc/<pid>/oom_score_adj passes fd to
> to unprivileged writer, we probably don't care?

I agree with keeping the writer-side check: a permission check should not be
relaxed without a detailed justification. Checking both the opener and the
writer is an existing pattern in the kernel (uid_map/gid_map), and it is also
what Documentation/security/credentials.rst, "Open File Credentials", asks
for. So I'd suggest keeping it for now; if there is a use case for removing
it, that can be discussed in a separate patch.

> program that inherits it as standard output.

For later readers who wonder how this can happen in practice, sudo's
-S -p is a ready-made example (the prompt is written to stderr, before
authentication).

And there are also a few existing instances of the same pattern:

- /proc/<pid>/timerslack_ns: the reach is even wider than
  oom_score_adj; any process can be the target. The fix is the same: add
  file_ns_capable(file, __task_cred(p)->user_ns, CAP_SYS_NICE).

- /proc/<pid>/make-it-fail (proc_fault_inject_write,
  fs/proc/base.c:1409): the same writer-only capable(CAP_SYS_RESOURCE);
  there should be no security impact, but it could be fixed along the
  way for consistency.

--
Chen Linxuan
