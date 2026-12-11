Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006485;
	b=q8oKcXelB+p55vUmpvFtF7dp/DpHR6SsS9SJa5EPKKMOzTH+nf/LVfkyHpQ+TxVm4d4m
	 nqRVL1uHnIdw1kGSIsJX0NDhPKdbg03Loo2/8N7nfx/ndXOXa8d8iXXH6Md1NtbAmrxiH
	 gs60TyC6XPN315PkDw0KyRyyyv0QAJFC0B060DcEahIqKSqG9CJRguL+pTR7udJYKHI5a
	 jG/RUS17nKbCI8Br3XjWvfqtjazM8j0CsHUnvyoM4Oo5xVOLO1yWi4C75m5RZScabLnu5
	 B38l8Mb+NxALTDTKHUnEHzLzfcYOH9ooA4PmWRzzHw5E3ToHq9skGbRQ9/peZtIGGjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3s1EFK9RUfXf5/Wjg/ETGX156/yge7OSi9phieUSu3I=;
	b=hvD1BzBrEfVXM4jm16extouvRuQ7+bNAVltHVVZOe07G2ajJkHXRCGd2zTlrsgPJaSw4
	 ZQbLFPhub47kKYLhVwrvmc0Sxtc1H7HtRVQuOAiNSfMknW/lHTj+bspjipo416dA1z1/2
	 y2jjFLe8ynZfkDELY1xEQmHDfNWU/S0VgB6EHf6E+UG40ZG1bYHypidOEJzxoSfx1JPwR
	 s/m/BO4oqdMgrUZMAELAYkEd80asn9Cy45x3xfZQyN3CI/aiZmlTgSi9F3N7OmNdFB/a9
	 C0KUtuTokkNBB1sijupb8ZYgCGQX5wBAsX/xJoFRncbfCibGMjzq36WkQ1AMzLWV4DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0txmlB/E";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E73606A6A4
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47E73606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0txmlB/E
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso2017926eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006484; x=1797611284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3s1EFK9RUfXf5/Wjg/ETGX156/yge7OSi9phieUSu3I=;
        b=0txmlB/E9+cnripnzJEuRVeOF3V6SS2CReNbJgRcAp22fI5+mzcbojT4SwS9nDObIm
         tI0jiEpLi5ucqjSiAh+6lBiwj26g2dNNoFlCR/eycB2rhJCwyQAoh/lc7dr0lH4wuutT
         s+UpvNERn9qiNKTpb/m1PNtVs/4/KVkECL3y52KnWDX/1C5FSPYXqehNId4rRFx8rXjU
         /PdZ2frWKj9BWgWO1uoOgs8fz+QcTk6mUwqgO5F40QK2TyFqExBOYxc+6O4CidofDwsI
         TWwBij1pRZ/Lsit7QOhXKLWBYgjasfvK2zUyIZL71u9p9SgdF9VW2wWvBB9ZQpQxVvpM
         +rtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006484; x=1797611284;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3s1EFK9RUfXf5/Wjg/ETGX156/yge7OSi9phieUSu3I=;
        b=W3x9uRKGCmWPLw05zBAr1QPhAL6wsIYn4hsyBqoRuGwKlg7aWyB0DaoY0/p8y13bRk
         0FVL2Y8MCtFCE1ARLy7ScH7j3h3jHgjpW71zJhHT4lvhdQPSgjnlMaC4H8Y1PMncPPqi
         jw/ef6dWV+miFZ3sQ46fHnKQoI8hxEw21TbDWkiEFrSTs8GeXc17bHNVHojjKBne4KzF
         rrS+Ct3a2Efqo4Z3wY18XunejbdAp8k9m1eneojdvu6V2BvEA5m+/fPkvj28HMwLutXH
         e3BIh083mi5eXb9D5V5cYwRpMSRTugoKwPuTnd8hAgvvkN7zJ9FHH9A0Aax1tMKUOSMx
         dDdw==
X-Forwarded-Encrypted: i=1; AL+hErHCDzJVi0Kl5ZXHbCB+tCAMGwnUacodLZrdRfJ3Mel4N6g66hRoDvuct5ifpTMlcrH+LfZPDQxWkSSnXA8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1nAkUG5ML0RN3oJz20bpyktamJsZ5UkT5xZIKMGb+6LNEVxle
	TARS6DrdJA4Qh9WC7FeXkueFu/r2dsL3r0g6Oskfypjg9QJDZN98kJYz
X-Gm-Gg: AZFdTZe+ImdF2+YpTkbNZN16EQUgbXGWds2r3iF3XuIcl0Gge36kBXjMqziDKgxcrh3
	tsTV4L0vLa2fTcG0bbUGwHnt+FxBqT0kcGRJLHOWPuaDwLET6qmIox4jeSnCW0le/YVf4GB6Hvh
	mAsYTk1eClM+Ur+EiQvNEdukfIBPfxA9XiVsoKRfN+0az7XKJVRj/ONiZ72pRSDdk1rmG28rXaM
	hztPOp/AIjA/5HiSNeZMTXCNl3jGEI8UIT+yNT0Gu7vdKIUg2pVqj9GNtVcHEsYrFwHU+vsHryy
	uJaxgMMBf58MPNrFgFgfIoOCq9BnkcgrGw5CmgzrCXJA4GvUyCiW80amdOu4BNSjPTHFL9WolxB
	0he+8bGqHhzeuZ9q1Rk9mKPqayKY5+dT6sneiBJhW59Glb0B/O5jx1O/WRr7znRj6UiNor8Dk3t
	NwTf8jUtoDCZ7IJL5A/o/xcWBaccfYb4d3joKCzx35QdnmtKJ7+J3Ay/n7Ex97f9KDfgfCKdn3/
	udtfAkk7MIxNu5IMnbqdVpd1ktxy+7M+LaPpVKo2frYw3GD3E5K3/+vYFgpuKuz76q08xKhkzMN
	aHjTQZxlfgVdDGmtA5t8OubAjDCxXLIgqpjidXOd6Lwp
X-Received: by 2002:a05:7300:7c18:b0:387:49fa:acd with SMTP id 5a478bee46e88-389e36e3976mr2876469eec.41.1797006484279;
        Fri, 11 Dec 2026 08:28:04 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460526sm11279220eec.2.2026.12.11.08.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:28:03 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/7] usb: typec: ucsi: Clear the connector state on unregister
Date: Fri, 11 Dec 2026 13:27:57 -0300
Message-ID: <20261211162758.2939006-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211161608.1773-2-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com> <20261211161608.1773-2-tvlad744@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have been looking at the same hole. ucsi_unregister() frees the
connector array and leaves the pointer set, and
ucsi_connector_change() indexes it. Clearing ntfy after
cancel_delayed_work_sync() is the right order: ucsi_init() assigns
ntfy while that wait runs, so a clear done before the wait does not
stick. The spinlock keeps the exported function callable from atomic
context.

The lock does not cover a backend that touches ucsi->connector on
its own. ucsi_yoga_c630.c reads connector[0].port before calling
ucsi_connector_change(), and that notifier is still registered
across ucsi_unregister(). ucsi_ccg and ucsi_stm32g0 also leave the
IRQ up until after the free. The lock closes dispatch through
ucsi_connector_change(); those callbacks still have to stop before
the array is freed. Worth a look if this lands.

I will not send a second core patch for this.

Reviewed-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
