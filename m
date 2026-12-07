Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630430;
	b=Y21qSz+vLBstFp1nLPe2sEPLnsIecGoQiaUneJbfP8Wt8Wt0y3xItfIV/XDaVbk9PEsa
	 Tt+w1bPlmk2Y43/j8nAP/RxY3jpTeIx1CyJp6mWta8I4P6UESPVqcZpUzTmswKubHBLOn
	 EilOuqM1g5y7rGkj6Y/EN7dCufBbVi6i6M0tvktwU0FtGDP40ISol0mi/HUfTUQthMtFF
	 spfRVsbb+MT0TD5tRblZKIiXcJApTw5LlAeziaKFIBeQdmr9985SA1BzZuhOaYIu2vnph
	 RnmCR+qCIc2M5nSDO/GYPG+wvPct+AqP4fAVCQJw/LczqLxiOIK1sHtDe2A8cq0OwgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630430;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=qWLff2mK0bmx6WkDJoCao5hJhBRnZ1quk7MuWHCVvg8=;
	b=rTNjziJ4JGvqTgg3uxmB76haTYlfIMMb8uOUbPlLp1XLYdCMHzJHMycf84G48gVWkPUJ
	 HyhJd/czQ9HhTqocGH2fUFJ8mE5W3Eodkj9ljcNU7/OGUG2YYP6BkNVagXCGranh/6Vra
	 k8vXkHm7FGiIEd7OQIRuSmeIOvWSpfu1hc+hBltdXqjRLnjcY59VGCTjl/huFPgdStyNp
	 +bxHAkTRjMurBVCkM2h7yvWw7pO4+VVvBaoJWPHPhE3MrlhvYqgCFj1vh2Y7FxF772yYv
	 F3LUQOvFN9gjAFAOtCYU5F/xhW/XGaW7KouDsMI04fqVulW7Mg/PolORrS2JqvhM4ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=pVwIZ8X1;
	arc=none smtp.remote-ip=212.77.101.9
Received: from mx3.wp.pl (mx3.wp.pl [212.77.101.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED922606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED922606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=pVwIZ8X1
Received: (wp-smtpd smtp.wp.pl 26539 invoked from network); 7 Dec 2026 09:00:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1796630414; bh=qWLff2mK0bmx6WkDJoCao5hJhBRnZ1quk7MuWHCVvg8=;
          h=From:To:Cc:Subject;
          b=pVwIZ8X1wvJBYqa2E1EN6MDwj7+x+EkZCZJV26LSe8ynaYpHk+2MScs967fV21BmC
           1FJeoOcK9ydLbatkq/t6czoqNir7wNaZxb+Y/Lh0IGMrqXyfJg0G9D7MTba3EEYLkk
           09O8Rq+s0c+zIB9UjY3VR/cEQtw1swn/owkVhKpy7y0vn+odQuAjOVHaNV5daq+QDf
           NiZl6eyYtI4uVE+Y495uerlA4rVJa7gKLvgsQ2jWyvFoTl0pP5q50rqEtCqngS0Dh1
           GqludrV68FBEd54Gu/3nKotH4NhLAyw778uZXnqnyf7dkePOtIV0BiRngaMgDcUHpp
           dWBFCxlYi5vEw==
Received: from localhost (77-236-5-223.static.play.pl [77.236.5.223])
          (envelope-sender <stf_xl@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <luob87709@gmail.com>; 7 Dec 2026 09:00:14 +0100
Date: Mon, 7 Dec 2026 09:00:13 +0100
From: Stanislaw Gruszka <stf_xl@wp.pl>
To: luob87709@gmail.com
Cc: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless v3 2/2] wifi: rt2x00: prevent TX_STA_FIFO URB
 resubmission on error and teardown
Message-ID: <axZnjS9WbQ_JSZM_@wp.pl>
References: <20261204060647.476-1-luob87709@gmail.com>
 <20261204060647.476-3-luob87709@gmail.com>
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
In-Reply-To: <20261204060647.476-3-luob87709@gmail.com>
X-WP-MailID: 4b1393c251bb39f16ea82eee2c675d47
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [sWNE]                               

On Fri, Dec 04, 2026 at 02:06:49PM +0800, Bin Luo via B4 Relay wrote:
> From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>

First of all, before posting please cleanup AI generated text to
something that is readable.

> Two TX_STA_FIFO polling issues remain on URB failure or if a TX queue
> fails to drain before rt2x00usb_uninitialize():
> 
> 1. In rt2800usb_tx_sta_fifo_read_completed(), a non-zero urb_status (such
>    as -ENOENT from usb_kill_anchored_urbs() or a bus error on disconnect)
>    jumps to stop_reading: and runs the rt2800_txstatus_pending() race
>    recheck meant for normal completion.  When TX status is still pending,
>    it sets TX_STATUS_READING again and returns true to resubmit the
>    failed URB; if usb_submit_urb() then fails (e.g. -EPERM while killing
>    anchored URBs), TX_STATUS_READING stays stuck set.
> 
> 2. In rt2x00usb_uninitialize(), usb_kill_anchored_urbs() runs before
>    hrtimer_cancel(&rt2x00dev->txstatus_timer) and cancel_work_sync() on
>    txdone_work, allowing txstatus_timer to fire after anchored URBs were
>    killed and submit a fresh async TX_STA_FIFO URB.

FWICT all this is not true, because either rt2800_txstatus_pending(rt2x00dev)
is false or we get error from USB layer (or device itself after disabling
TX/RX).

At this point, I would only consider the patches as valid/needed, if I get
reproducer for the problem. I understand race conditions could be not 
easy reproducible, but I guess you can ask AI for places where artificial
delays can be put to trigger the issue.

Regards
Stanislaw

> Clear TX_STATUS_READING and return false directly when urb_status is
> non-zero, guard TX_STA_FIFO timer/URB rearming with
> DEVICE_STATE_INITIALIZED, and cancel txstatus_timer before
> usb_kill_anchored_urbs() as well as after draining txdone_work.
> 
> Fixes: f421111b5e69 ("rt2x00: rt2800usb: rework txstatus code")
> Fixes: 6232c17438ed ("rt2x00: avoid introducing a USB dependency in the rt2x00lib module")
> Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
> ---
> Changes in v3:
> - Resend cleanly via b4 web relay (v2 was line-wrapped by Gmail);
>   no code changes from v2.
> 
> Changes in v2:
> - Split into a separate patch with its own description per Stanislaw
>   Gruszka's request.
> - Clear TX_STATUS_READING and return false directly when urb_status != 0
>   in rt2800usb_tx_sta_fifo_read_completed() instead of jumping into the
>   stop_reading: race-window recheck.
> 
> Validation:
> - scripts/checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks
> - W=1 KASAN+LOCKDEP build of rt2800usb.o and rt2x00usb.o:
>   0 warnings, 0 errors
> - QEMU KVM (v7.4-rc4, KASAN+LOCKDEP) tested both standalone (when Queue 0
>   fails to flush) and together with patch 1/2 across sysfs unbind and
>   physical USB disconnect: 0 killed-URB resubmissions, 0 warnings,
>   0 KASAN, 0 Lockdep.
> 
>  drivers/net/wireless/ralink/rt2x00/rt2800usb.c | 16 ++++++++++++----
>  drivers/net/wireless/ralink/rt2x00/rt2x00usb.c |  8 +++++++-
>  2 files changed, 19 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/wireless/ralink/rt2x00/rt2800usb.c b/drivers/net/wireless/ralink/rt2x00/rt2800usb.c
> index 15de3db..0327785 100644
> --- a/drivers/net/wireless/ralink/rt2x00/rt2800usb.c
> +++ b/drivers/net/wireless/ralink/rt2x00/rt2800usb.c
> @@ -99,8 +99,8 @@ static bool rt2800usb_tx_sta_fifo_read_completed(struct rt2x00_dev *rt2x00dev,
>  	if (urb_status) {
>  		rt2x00_warn(rt2x00dev, "TX status read failed %d\n",
>  			    urb_status);
> -
> -		goto stop_reading;
> +		clear_bit(TX_STATUS_READING, &rt2x00dev->flags);
> +		return false;
>  	}
>  
>  	valid = rt2x00_get_field32(tx_status, TX_STA_FIFO_VALID);
> @@ -118,7 +118,8 @@ static bool rt2800usb_tx_sta_fifo_read_completed(struct rt2x00_dev *rt2x00dev,
>  	if (rt2800_txstatus_timeout(rt2x00dev))
>  		queue_work(rt2x00dev->workqueue, &rt2x00dev->txdone_work);
>  
> -	if (rt2800_txstatus_pending(rt2x00dev)) {
> +	if (rt2800_txstatus_pending(rt2x00dev) &&
> +	    test_bit(DEVICE_STATE_INITIALIZED, &rt2x00dev->flags)) {
>  		/* Read register after 1 ms */
>  		hrtimer_start(&rt2x00dev->txstatus_timer,
>  			      TXSTATUS_READ_INTERVAL,
> @@ -126,7 +127,6 @@ static bool rt2800usb_tx_sta_fifo_read_completed(struct rt2x00_dev *rt2x00dev,
>  		return false;
>  	}
>  
> -stop_reading:
>  	clear_bit(TX_STATUS_READING, &rt2x00dev->flags);
>  	/*
>  	 * There is small race window above, between txstatus pending check and
> @@ -134,6 +134,7 @@ stop_reading:
>  	 * here again if status reading is needed.
>  	 */
>  	if (rt2800_txstatus_pending(rt2x00dev) &&
> +	    test_bit(DEVICE_STATE_INITIALIZED, &rt2x00dev->flags) &&
>  	    !test_and_set_bit(TX_STATUS_READING, &rt2x00dev->flags))
>  		return true;
>  	else
> @@ -142,6 +143,8 @@ stop_reading:
>  
>  static void rt2800usb_async_read_tx_status(struct rt2x00_dev *rt2x00dev)
>  {
> +	if (!test_bit(DEVICE_STATE_INITIALIZED, &rt2x00dev->flags))
> +		return;
>  
>  	if (test_and_set_bit(TX_STATUS_READING, &rt2x00dev->flags))
>  		return;
> @@ -164,6 +167,11 @@ static enum hrtimer_restart rt2800usb_tx_sta_fifo_timeout(struct hrtimer *timer)
>  	struct rt2x00_dev *rt2x00dev =
>  	    container_of(timer, struct rt2x00_dev, txstatus_timer);
>  
> +	if (!test_bit(DEVICE_STATE_INITIALIZED, &rt2x00dev->flags)) {
> +		clear_bit(TX_STATUS_READING, &rt2x00dev->flags);
> +		return HRTIMER_NORESTART;
> +	}
> +
>  	rt2x00usb_register_read_async(rt2x00dev, TX_STA_FIFO,
>  				      rt2800usb_tx_sta_fifo_read_completed);
>  
> diff --git a/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c b/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
> index c9fbc37..8d77cd5 100644
> --- a/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
> +++ b/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
> @@ -745,10 +745,16 @@ void rt2x00usb_uninitialize(struct rt2x00_dev *rt2x00dev)
>  {
>  	struct data_queue *queue;
>  
> -	usb_kill_anchored_urbs(rt2x00dev->anchor);
> +	/*
> +	 * Cancel txstatus_timer before killing anchored TX_STA_FIFO URBs so
> +	 * the timer cannot submit new URBs afterwards, then cancel again
> +	 * after draining txdone_work in case an earlier callback rearmed it.
> +	 */
>  	hrtimer_cancel(&rt2x00dev->txstatus_timer);
> +	usb_kill_anchored_urbs(rt2x00dev->anchor);
>  	cancel_work_sync(&rt2x00dev->rxdone_work);
>  	cancel_work_sync(&rt2x00dev->txdone_work);
> +	hrtimer_cancel(&rt2x00dev->txstatus_timer);
>  
>  	queue_for_each(rt2x00dev, queue)
>  		rt2x00usb_free_entries(queue);
> -- 
> 2.43.0
> 
> 
> 
