Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527074;
	b=Ehh4y3uCtDgnC15OKsIAiVkr1cEPr+usNdbMHzwybIb3Lg6rrGk/lYTrll8oNCqNA0Gs
	 t+tlgRKVdy2VHFtFegoXXtpC8+CE5gI46n9Sq0bfuR4YFyIrdWl+ZDzwbwlFfPR115mFh
	 9QKJrlftlsYtor7CKkv3TEhoNeuKL0IKRwf23ak0nPOQB49rxr0Xyj3yUC0h57xUGZyx+
	 6YLZP3cCbmgcNun3QeUsIDnSvDFHzpKnXwR0PRfeJfBCbvwnwj1wnL0qednYJqIL7tAFU
	 Akb8GD4GOEYipbyl8p6xoOODaOPmtUIgUJOz+hS9zyqTvEedrgM76ceQ+6vzeAozcdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527074;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4RXKxdof/AAKMPe9V2WYMEtt33DacTZLVkwxx2Ca7ms=;
	b=UfTemLVN7Am/X1QxHwbFIfQ/ew47cpo1FjhIhJAqHEELCJ0ToFOQPleCJ7AWXwchT0k0
	 LfaaKIK5bznxRqNe+Oa6bg7KBs4K0DHcJZy8jaj7QPKWmOJqa4kqXx7mRT9QReTxb57Mh
	 yrzi06zBrWOEsnmiA/q3bemvgU0RltTGMXybDz53+AJec9oGaydTtH4T/sM4H7k7ubmOY
	 ghFsvdlGaF4TUmRbVrSFWyJvDm1uuH+icD0KSfDjZriX2WchPxSrGU9FnK7f4MXxCprpQ
	 XSMLtg390nj1mgXAvDTxJiD49oUYT9EeAj6yP+ABsyUne3K2u5bXF1aUbDu9O2wrZbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kF0QlGvk;
	arc=none smtp.remote-ip=95.215.58.108
Received: from out-108.mta1.migadu.com (out-108.mta1.migadu.com [95.215.58.108])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7434606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7434606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kF0QlGvk
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ltqr76eFkWXvvrKymNElE4MyW/6xqBmUR7c+aRALm+8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798527072; v=1; x=1799131872;
 b=kF0QlGvkrObfAQrjQbUczksp8ZZ9oKRKajUGw9sgW1ybTTaxnfmvCIGVHWsJQW5ul1WMfYzS
 wF5kOkzcXgWP7SGeLrQpabJSS/iQHrhuYNNnbsfFDAQdiOIddPkXzt315PPjn7dsAvSpcR3pBvG
 JTSrYoFAdlwHP/GjYMuMda8c=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 75cded384687b192;
	Tue, 29 Dec 2026 06:51:11 +0000
X-Mizu-Trace-ID: 75cded384687b192
X-Migadu-Flow: FLOW_OUT
Date: Tue, 29 Dec 2026 07:51:08 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: linux-wireless@vger.kernel.org, Ziyu Zhang <ziyuzhang201@gmail.com>,
 Ping-Ke Shih <pkshih@realtek.com>
CC: Yan-Hsuan Chuang <yhchuang@realtek.com>, Kalle Valo <kvalo@kernel.org>,
 Chin-Yen Lee <timlee@realtek.com>, linux-kernel@vger.kernel.org,
 baijiaju1990@gmail.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_wifi=3A_rtw88=3A_Fix_deadlock_b?=
 =?US-ASCII?Q?etween_WoWLAN_suspend_and_watchdog_work?=
In-Reply-To: <20261229043156.30866-1-ziyuzhang201@gmail.com>
References: <20261229043156.30866-1-ziyuzhang201@gmail.com>
Message-ID: <0A77795E-8196-4E19-9F24-86134F13EBB6@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On December 29, 2026 5:31:56 AM GMT+01:00, Ziyu Zhang
<ziyuzhang201@gmail.com> wrote:
>rtw_ops_suspend() holds rtwdev->mutex across rtw_wow_suspend() ->
>rtw_wow_leave_ps() -> rtw_wow_leave_linked_ps(), which calls
>cancel_delayed_work_sync(&rtwdev->watch_dog_work). Because
>rtw_watch_dog_work() acquires rtwdev->mutex, an AB-BA deadlock occurs if
>the watchdog timer fires concurrently with suspend:
>
>  rtw_ops_suspend()                    rtw_watch_dog_work()
>  -----------------                    --------------------
>  mutex_lock(&rtwdev->mutex)
>  rtw_wow_leave_linked_ps()
>    cancel_delayed_work_sync(wd)       mutex_lock(&rtwdev->mutex)
>
>Cancel rtwdev->watch_dog_work before acquiring rtwdev->mutex in
>rtw_ops_suspend() and remove the cancellation from
>rtw_wow_leave_linked_ps(). Outside of self-rearming (which
>cancel_delayed_work_sync() stops), watch_dog_work is only queued from
>rtw_core_start() and rtw_wow_resume_trx(), both serialized with suspend by
>mac80211. If WoWLAN suspend fails, mac80211 falls back to drv_stop() and
>later restarts the device on resume.
>
>Fixes: 44bc17f7f5b3 ("rtw88: support wowlan feature for 8822c")

Cc: stable@vger.kernel.org

>Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
>---

Looks good to me,

Reviewed-by: Luka Gejak <luka.gejak@linux.dev>

Best regards,
Luka Gejak
