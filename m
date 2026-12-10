Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901073;
	b=2i3ZOgzKYiyw8J+zcsoiGbGoUSOU7HKA/TqLEd9CEG/D7/I0CCKStx0Q+jTfEv301CRc
	 0aTe5yMzpFnG+AD7/ACo7YdthBS4d5jz9laUngvfNx5W6Eug4cKbGNuA6EbDLVX1O0R1o
	 Uc2miYocq1LmoFImn6alf3bblG7acxKwvlQWg+Duv/ztyk9WD9DfZzDS8k+wgtekrRZNk
	 5fRuJ8WY44IdmmjykYqpSC9fUX8LzdbAMS87X8Vl66RtUXbwnD9oeS3PCHwRTypsNKu3L
	 o+WMVv8n5DRw0yXIvwhyqYqDZR36v/vsWqH9toP1br0ziQt0Vp8sWI0pcyatPh6EtHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=77WBbeNxPSZLfGEW7vsgXX/PqES9lRKpbmPXiAzvqxk=;
	b=Haon8zY0IyNIwpFhwY2fnoUbgL280XqeWJakXHuG/5+AY6dwYjZGJHmMjP3nz7ukbb4i
	 /Eio51Pi+PuYyiPyqunu2z2ITc/ae4yRvmsHzEPZ7NLRRI2UFY8Q4cNpRrcu1FYfD5VWU
	 gmt9xBLAx5nBHTV926cppC2I8c2b3jNzfRxDB6U/2xHnh+F38axUH1D7wKxtqJHwaKKn6
	 Nb/fJCmYEzNO3+azMtlAQ9jE6xs8847lVts6cJK+yc1SazWSGNF+I1wLQ2+PYrFd/6yCs
	 b3CDpjQ3cniNE+IQUjtNESEMqMqUQ5bNOTk9v6All4cBaQYcZ0WSch6dblCvAS1QyLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AAgEs097;
	arc=none smtp.remote-ip=209.85.167.72
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com [209.85.167.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D8B606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AAgEs097
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5c3512a44d2so893436e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796901071; x=1797505871; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77WBbeNxPSZLfGEW7vsgXX/PqES9lRKpbmPXiAzvqxk=;
        b=AAgEs097Sj+S74h6yIBJQ8yH07lRkX7LdsGB9IetxP1NHMsZRudf5geSMV5fTok0SC
         nwns+ohXUDlUvsSGC9pYcr4l63senBsHF/gaa+ha99P41A87o7pueIelsYFaGEPtYqPb
         Lth+EVxcxdTuM7cCgzX8TMQ+1xfbwB2Ug6hgpIvcExGs3Znh8izsvTugmRdSDpIT6nyb
         gYsj1nX3rkXkfJ+TBgEQHvQVp7LmluD2A6QwSyHMrfiuHHK5sDmIOh7jTrQJIK7Efdcy
         6+NyDrLojZhnlTsrsU8YSD0pSEwLDDurhx5KUD+pdSuu7oJEA9zlbWXhxRGT98m60Qfy
         pxnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901071; x=1797505871;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=77WBbeNxPSZLfGEW7vsgXX/PqES9lRKpbmPXiAzvqxk=;
        b=SeJAem4rTOm7vby5G34zPuL4rnAw5Bo+pmOVZNtq4ffU3XialVIiaP0dW42yIVcjKY
         V3GYFItT+NGJsEytJgwXPPFSAHYpESgYwVTifubyrE9shUSFI+tqPcO1Bkh+dHz2DHQ4
         hADc5pz7qvgYyWDrj2Qg4geF6lk7UNjz/vcUupne1Edg4a0HGUBaJkQKLNUBN8lJRKXE
         C6Hgf5X3h0lDzVP1ILSVPr4HdaQQAzCXvmGuY3Xaf6wLsmg5mfexP7IxgVPCNjl+T7D8
         8Gg7V95SYrvyNJJL0v6hHf4BWFdmanINf/u9agjydrqbMT5yf5upzdsz1rfKgN14Vxaf
         z5Fg==
X-Forwarded-Encrypted: i=1; AL+hErFkdcKDOs2waTUiCNxs3igHCLzu6F7sU5JzuNn25e5JS/vek4EgvVxvZ4rv8ffQXbhheCJKzzfN0F2+hDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2HBbfhKJLCyG/z1EFUpRqmVKVtIer91dEpJL0zOD1rmrChka/
	q/2OunUULHQcK1NHUMIjm6L6dYsTgPqIXbeDUr4us00Do3ZzgaHC3zQvhlMV4RtOBdCnLZnAuDQ
	Zks7NY6s4qw==
X-Received: from lfpm11.prod.google.com ([2002:ac2:4acb:0:b0:5c3:1975:229d])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6512:3193:b0:5c3:a59e:5f9c
 with SMTP id 2adb3069b0e04-5c3b4b33d53mr1298826e87.20.1796901070912; Thu, 10
 Dec 2026 03:11:10 -0800 (PST)
Date: Thu, 10 Dec 2026 11:11:06 +0000
In-Reply-To: <axk87KPkjKPdnHep@tzungbi-laptop>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208115556.3427527-1-dbalint@google.com> <20261208115556.3427527-2-dbalint@google.com>
 <axk87KPkjKPdnHep@tzungbi-laptop>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210111106.1332754-1-dbalint@google.com>
Subject: Re: [PATCH v4 1/2] iio: adc: add cros_ec_pwrmon driver
From: Daniel Balint <dbalint@google.com>
To: Tzung-Bi Shih <tzungbi@kernel.org>, Jonathan Cameron <jic23@kernel.org>
Cc: Daniel Balint <dbalint@google.com>, Lee Jones <lee@kernel.org>, 
	Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
	Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, linux-iio@vger.kernel.org, 
	chrome-platform@lists.linux.dev, mfd@lists.linux.dev, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 07:35:08PM +0800, Tzung-Bi Shih wrote:
> The patch looks good to me, but Sashiko raised [1] a few issues worth
> addressing:
>
> - [Medium] iio: adc: cros_ec_pwrmon: stale MKBP events corrupt subsequent
>   latches
>   - I'm not sure there is a good way to prevent delayed MKBP events from
>     corrupting subsequent latches given the current protocol.
>   - Skipping in cros_ec_pwrmon_notify() when queued_during_suspend is a way
>     to handle the suspend/resume case.
>
> - [Medium] iio: adc: cros_ec_pwrmon: PWRMON MKBP events trigger spurious
>   wakeups
>   - Avoid treating EC_MKBP_EVENT_PWRMON as a wakeup source.
>
> - [Medium] iio: adc: cros_ec_pwrmon: missing PM ops allows latch during
>   EC suspend
>   - Stop latching during system suspend.
>
> - [Low] iio: adc: cros_ec_pwrmon: timeout race discards complete latch
>   snapshot
>   - Check received < st->num_channels instead of !ret, in case the last
>     event arrives right at the timeout.

Hi Tzung-Bi and Jonathan,

Sashiko findings have some relevance, mostly when it comes to
userspace triggers tied to suspend events, which we don't implement yet,
but plan to. Since for both of you the driver looks good, should I
address these findings in a separate follow-up series and apply v4
as-is, or would you prefer these folded into a v5?

I was planning to send a dedicated suspend/resume-related follow-up at a
later date after the initial driver lands. This would keep the initial
series focused while cleanly covering wakeup filtering,
queued_during_suspend handling, device PM ops separately, and let us
test our userspace pre-suspend latch flow end-to-end.

Thanks,
Daniel
