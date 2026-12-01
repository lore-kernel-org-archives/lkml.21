Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143191;
	b=GoT9fIj8gPQ6EPifVZOGvHXZiTYahaxPt8B2/aHVvPXCWeDe63X7O7JXtvmlVpQg2fmB
	 qw0134tsvDeDswNeEmhWMoq1e0PxzQr9lZG3mWhUblYBhuNOVL++PMZ2hfKTSRJG0MNwM
	 kmLTXjAKYQYvWwziGKlk/PabTnt9jwVP9Pdkly5kx5lm5vMMbTDN+d1hkbkFfUb66SiH0
	 hDMq+giW/qLWVagopVukM3R7N9VCsYBZLJg9d5n13wtm8qZCn04T6OKpgSysIsf080EzT
	 qJIZ51yzEAPe6efx382ZkNJgJh0EdWB2X9L2JHDVGZR+3s7yn+KWEPh/gipEtNL6S8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143191;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=+2+6nP70AP5yhFzsmfAtlR00NB1CuUP6cPS2gap44rE=;
	b=4LjECS0lPw4p8pyKYtjvRNaHY6uELoDRiRt8ta/MCrjBl/rKwEz0MxjFWHrq7CCbMvTz
	 m6Bi7qvBYjMNGJs0vzgcE8Qucf3/hS599+0oXp6VK+YgRTalufc6Mmv6AfzM0Oyj9rgc8
	 C0hIFTDWRjE1022er2lXigSdWuEYO9saiOAULyxU9J3O+O+FKHqWStMdqTE/Bo8OA+YcS
	 jOVi/FVAv3f9uN1QKiHu7ySfHCew3GYBy4d2h9jg4lt9QSUcwRwjUJxMTTjVLu9WRIc8B
	 aM2Dnpv+Pr4yxVDXKeA5T7f62GYq1HFw9+4rw2yR6di17i8jA3ep31tWqZJM+ompSVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b="a3/Vfksb";
	arc=none smtp.remote-ip=212.77.101.11
Received: from mx4.wp.pl (mx4.wp.pl [212.77.101.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44138606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44138606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=a3/Vfksb
Received: (wp-smtpd smtp.wp.pl 12118 invoked from network); 1 Dec 2026 17:39:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1796143181; bh=+2+6nP70AP5yhFzsmfAtlR00NB1CuUP6cPS2gap44rE=;
          h=From:To:Cc:Subject;
          b=a3/VfksblqzXQd/PxJ/DjMOn9j5PW+XxTZogIuXmmkjnnsOnl6rvhcbtz4cicOBbl
           HRCwyMIkQDRVDWl4JhbDa2bd2JLsUnzra04EQbNc3tPIQpEPI80oQmYHjT5llmryj6
           0wwLNFwOudrfexREnXaRCfkySgUupxFNTSWMiOmT4uQol+28+SefbQWKzRgSXy+DXt
           VeiETRLicIhSd+aVGr/m6lDFGfzJvsg2u/eL+IlovMDKBch1v5RFcxGiK7qaMJGiEj
           lg9w+KDVS64bbelI/J7RHW7JbdoSVXngCEmAaTwrKq6uf1Uu+gBKHxAiYeprbhPgBf
           Z8sy14t2BRuqQ==
Received: from localhost (77-236-5-223.static.play.pl [77.236.5.223])
          (envelope-sender <stf_xl@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <luob87709@gmail.com>; 1 Dec 2026 17:39:41 +0100
Date: Tue, 1 Dec 2026 17:39:41 +0100
From: Stanislaw Gruszka <stf_xl@wp.pl>
To: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
Cc: johannes@sipsolutions.net, linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] wifi: rt2x00: prevent txstatus_timer rearm during USB
 uninitialize
Message-ID: <aw74TesphbfOjFdW@wp.pl>
References: <20261126065132.971-1-luob87709@gmail.com>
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
In-Reply-To: <20261126065132.971-1-luob87709@gmail.com>
X-WP-MailID: 72304e2f11f8298529fa45aff7534810
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [oQMU]                               

Hi,

On Thu, Nov 26, 2026 at 02:51:32PM +0800, Bin Luo (University of Electronic Science and Technology of China) wrote:
> rt2x00usb_uninitialize() cancels rt2x00dev->txstatus_timer before
> calling cancel_work_sync(&rt2x00dev->txdone_work). Because
> rt2800usb_work_txdone() calls rt2800usb_async_read_tx_status() and

This is under condition:

  if (rt2800_txstatus_pending(rt2x00dev))

which should be false at this point, or I missed something?

Regards
Stanislaw

> rearms txstatus_timer, the timer can remain armed after
> rt2x00usb_uninitialize() frees queue entries via
> rt2x00usb_free_entries(), allowing rt2800usb_tx_sta_fifo_timeout() to
> submit new async register-read URBs and queue txdone_work on torn-down
> queues.
> 
> Because rt2x00lib_uninitialize() clears DEVICE_STATE_INITIALIZED before
> calling rt2x00usb_uninitialize(), guard txstatus_timer rearming and
> timer-driven async register reads with DEVICE_STATE_INITIALIZED and
> cancel txstatus_timer after cancel_work_sync(&rt2x00dev->txdone_work).
> 
> Fixes: 6232c17438ed ("rt2x00: avoid introducing a USB dependency in the rt2x00lib module")
> Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
> ---
> Found by code inspection. Compile-tested on x86_64 with W=1 and KASAN (drivers/net/wireless/ralink/rt2x00/rt2800usb.o and rt2x00usb.o); not runtime-tested on Ralink USB hardware.
> 
>  drivers/net/wireless/ralink/rt2x00/rt2800usb.c | 10 +++++++++-
>  drivers/net/wireless/ralink/rt2x00/rt2x00usb.c |  2 +-
>  2 files changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/wireless/ralink/rt2x00/rt2800usb.c b/drivers/net/wireless/ralink/rt2x00/rt2800usb.c
> index 15de3db..57e04c6 100644
> --- a/drivers/net/wireless/ralink/rt2x00/rt2800usb.c
> +++ b/drivers/net/wireless/ralink/rt2x00/rt2800usb.c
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
> index c9fbc37..bfd5a81 100644
> --- a/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
> +++ b/drivers/net/wireless/ralink/rt2x00/rt2x00usb.c
> @@ -746,9 +746,9 @@ void rt2x00usb_uninitialize(struct rt2x00_dev *rt2x00dev)
>  	struct data_queue *queue;
>  
>  	usb_kill_anchored_urbs(rt2x00dev->anchor);
> -	hrtimer_cancel(&rt2x00dev->txstatus_timer);
>  	cancel_work_sync(&rt2x00dev->rxdone_work);
>  	cancel_work_sync(&rt2x00dev->txdone_work);
> +	hrtimer_cancel(&rt2x00dev->txstatus_timer);
>  
>  	queue_for_each(rt2x00dev, queue)
>  		rt2x00usb_free_entries(queue);
> -- 
> 2.43.0
> 
