Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375333;
	b=5H2Ca6lhFq7F0cqOCKdPyaunUcSWcu7aMC6Ee8D3bwvMXM8WVxhgbB8fF9uMw60al8F4
	 ZbCAutltcb+iPB7DkrVMZJCEXERAh7XyoE39/qLTgge3dzCyaWk7sa1hEbilk+QIut878
	 XT9uPMjKviwQVM9V2MZcAhfiFPhzywNCbhlBV/G8CxS9vWBhvrKC5iVRoJ2dozqO5kDMC
	 tQWwHAvp/KxVESAZrYnYbPH3k73ODCC8QqGh1TPCamqC7ci57J7goitE1rG+N7RxJJ7JH
	 LxwZX/J4wuA2iD1WajiPAt1TG3CuHPVrDaf+fokZD081cqEoSMY5kdGIig+IIqo5Zww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZZ6906QVq6WnLbHMVUSO4qiYqpUCw7A+abJ876zy+Xs=;
	b=NmYTc0hh28vNbqgnGs2sN9Df8JYx++WwHTf5OeR87+K/lRMZCel2lyWlahlhyNojm66J
	 HgzIYvM+GvmrY0YcAWskJ31D4xflnBtB7FjGu6zB51sE9SExHKzPXbW6QrWzW+IPziQ95
	 uoFBwvhcGmCKewZtv//fxdpUbfV9OkU0o31yRp4/okZ7KFWvvqGLtfMI2vdAI6kZA9L+F
	 nXJnPfDiNfq+DmSnORIGvkylE+RRvveu3ZMK941CKa4TZR1CDNAAg2TV9DO0GIpx744Q3
	 T24ATVVvsv5kxWcI0AOVHTy+qhrt1ZdqiPRvWGRZEUyA/DIQoMtQLDM5/koLZKCSS1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=philpotter.co.uk;
	spf=pass smtp.mailfrom=philpotter.co.uk;
	dkim=pass header.d=philpotter-co-uk.20260707.gappssmtp.com header.i=@philpotter-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=L1RCKyob;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F0D606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57F0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=philpotter.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=philpotter.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=philpotter-co-uk.20260707.gappssmtp.com header.i=@philpotter-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=L1RCKyob
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so966650f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=philpotter-co-uk.20260707.gappssmtp.com; s=20260707; t=1797375331; x=1797980131; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZZ6906QVq6WnLbHMVUSO4qiYqpUCw7A+abJ876zy+Xs=;
        b=L1RCKyobYDQjyxSqD0voaIx01Mjs59ze3zkb2hPMEvpzhAqV8fZ59GdPjYzSsU6fUV
         L/gZeJR0Y4xiNc1JS37Bg+FZTYVzVXEkz0SFPseuW4FeBUtBg6lyacnK324DrF/ALZXS
         gh5ayJ+UHtD3Ie/YHrFrPf+Ju6AXrM2mE3jkfyvRdPBfHrULn/ogVaydun9Cwt+DX1m9
         9brYC63Detdq73m87RH44AP2zeRDfj6IJGKfhvRIi60lSDEshDZl7jUZZEJ1Ejv0X2rx
         ThRvIznfDT/1tuQbjQmLnVpIHAmYGiUY6iX1jqnKhR8TSuZsloztMpaTjrVJLj8sXmWb
         Hq5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375331; x=1797980131;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZZ6906QVq6WnLbHMVUSO4qiYqpUCw7A+abJ876zy+Xs=;
        b=BJNwkrIY/9QoPhPra4QeJQ5F6Ijdyr8cjO9g6vPA8avMyqLX8lE8GObgdi3tjpHjNW
         KM1ZKYmjWmsZwg5BrSF/x+e5Ci4xqp6GG8fr1NZqkTs29/4RMGWCN957Y+Xi4C5eGW5X
         DKeyUONQdIgVg9i1j/YVY/WXnFzo1m6d9a9fE46XgdSS3GF17EwsqtgKZHnvjs71cQr3
         +9QLvkjgndVAlc8m93gP7EnlKt8e9U2GylLYHY3WnBLoAaijqOvnBm6yaPVIeNCdGym0
         Ai7ZMWcuLdEmipY4DOTkgBF5cbr+Wg87+J00UEDYWLEJq79j9W4FBMB87ZeTp34poY0n
         Q+ww==
X-Forwarded-Encrypted: i=1; AL+hErF8y2/jJ82ot77yzi2FCxiP3hIuI/9G9zirHI84z+l8V6bRSOW4mH8kM1IDWiV9wlqFyVbeyepxKy9/zVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWLtvf8rLdETOF7uBR5S36NBb5gYxzxKdJSIpfVPoaWSb0kOAP
	hRIDx0H6WhkaKkkrSvFMNjo2B9Hyew90SfHm4HzfPCx5tncFf6AavlXk2ggh6wNUAHE=
X-Gm-Gg: AZFdTZf2z1wLfpiYA9MF1j3uMbmuqdnE7J5EaiZzHM0txGgCA9OMZWfiJFmAPpq8x2g
	lpwUpDhrNgHiZkXiWAawLsvPpQuXDp4pblEMB3c/wrKDNqzxVm1IAo4m3c5neQRFDde+6WIgiAH
	zbBX9+kC1yrOTReyrvg5XjaQp1ORCSyVZwXG+ilmn9nTTvTtHNXsnWp09t7HSnH2qIzqkZEwUy+
	4vu8ZpNceLV4P8ZRDoO0nK20UUpiJ1wPaQ1u/Dxd8sX2EzppE2gtDfwUDa+gozllj3sdzaVUoXE
	WRXQs3JPiRpOlqoaE6FCS0t9xya15gnIWw9KOGstlYKzHDOrMNgGP4ln93DnOJKeJUQXekqjGIr
	haehAo7QQ4j8DZMtDz7v+FmuLxHxda17pFOqxJEANC16e8FIDokko+wG8PGNKLaEoUbo23cSoLX
	AmqpXIHBh2WQG8XM803zSbzW+ciq0Te5ifwrLrVEvdalptRRGiUDbQkgKWkDgjN8ledNgqjlFiW
	HvpLZzPJ3A+0zLpKmAeEghr5vMgUawcdCN3w8TFdbf4eVxlB/B4hVDZMgpNv+7pmgL+GWaol8tD
	RuV8ICKNyF/aFXbTbx06
X-Received: by 2002:a05:6000:290b:b0:4e4:c9e4:a45d with SMTP id ffacd0b85a97d-4ea5c13b7fbmr1242423f8f.30.1797375330542;
        Tue, 15 Dec 2026 14:55:30 -0800 (PST)
Received: from equinox ([2001:8b0:df16::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6a1sm1377180f8f.23.2026.12.15.14.55.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:30 -0800 (PST)
Date: Tue, 15 Dec 2026 22:55:27 +0000
From: Phillip Potter <phil@philpotter.co.uk>
To: "Hoa X. Nguyen" <nxhoa96@gmail.com>
Cc: jay@artiphishell.com, linux-kernel@vger.kernel.org,
	phil@philpotter.co.uk
Subject: Re: [PATCH v2] cdrom: bound the device-supplied offset in
 cdrom_mrw_set_lba_space
Message-ID: <ayHFX-yYtapk1wov@equinox>
References: <axj4o1WQhC4BEyji@equinox>
 <20261209074556.14744-1-nxhoa96@gmail.com>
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
In-Reply-To: <20261209074556.14744-1-nxhoa96@gmail.com>

On Wed, Dec 09, 2026 at 02:45:56PM +0700, Hoa X. Nguyen wrote:
> On Wed, Dec 09, 2026 at 06:43:47AM +0000, Phillip Potter wrote:
> > Thank you for your e-mail. I'd be interested to see your patch for sure.
> > I haven't yet passed on the original one for inclusion, but was going to
> > do so.
> 
> It is at the bottom of this mail, below a scissors line, so "git am
> --scissors" will take it straight out of the message. Against 36727e33dc6a
> it applies with git am, builds clean at W=1 (x86_64 defconfig, gcc 15.2.0,
> drivers/cdrom/ only) and is checkpatch --strict clean apart from the
> missing Signed-off-by, which is yours to add and not mine.
> 
> Two things to say about it, one that matters and one that does not:
> 
>  - the block descriptor length is rejected, same as his. If offset + 3 is
>    outside the 16-byte buffer there is no in-bounds byte to store to, so
>    refusing is the only thing left. (-EINVAL rather than -EIO; I have no
>    real opinion on which.)
> 
>  - the mode data length is clamped rather than rejected:
> 
> 	cgc.buflen = min_t(unsigned int, size, sizeof(buffer));
> 
>    Only 16 bytes were ever read in, so sending more than 16 back out is
>    never right - but a value larger than 16 is not by itself a malformed
>    reply, and that is the part I think is worth five minutes of your time.
> 
> > Regarding clamping/the size check, Jay's patch looked fine to me,
> > but evidently I need to educate myself more on the meaning of various
> > specs :-) In terms of breaking compliant drives, I'd obviously err on
> > the side of caution there.
> 
> Here is the actual wording, so you can check it rather than take my word.
> 
> The point is that MODE DATA LENGTH is the length of the mode data the
> drive HAS, not the length it just sent you - and when the allocation
> length cuts the transfer short, the drive is specifically forbidden from
> shrinking the field to match.
> 
> SPC-4, clause "Allocation length":
> 
>   "The device server shall terminate transfers to the Data-In Buffer when
>    the number of bytes or blocks specified by the allocation length field
>    have been transferred or when all available data have been transferred,
>    whichever is less. The allocation length is used to limit the maximum
>    amount of variable length data (e.g., mode data, log data, diagnostic
>    data) returned to an application client. If the information being
>    transferred to the Data-In Buffer includes fields containing counts of
>    the number of bytes in some or all of the data (e.g., a parameter data
>    length field, a page length field, a descriptor length field, an
>    available data field), then the contents of these fields shall not be
>    altered to reflect the truncation, if any, that results from an
>    insufficient allocation length value, unless the standard that
>    describes the Data-In Buffer format states otherwise."
> 
> Mode data is named there as an example of exactly the variable-length data
> the allocation length is limiting.
> 
> SCSI-2 (ANSI X3.131-1994), 8.3.3, says the same thing in one sentence, and
> it is the one worth remembering:
> 
>   "When using the MODE SENSE command, the mode data length field specifies
>    the length in bytes of the following data that is available to be
>    transferred."
> 
> T10 has put the published drafts behind a guest-access form, but the SPC-4
> working draft sits on their FTP area without one:
> 
>   https://www.t10.org/ftp/spc4r36u-temp.zip
> 
> (FrameMaker sources of the book; the allocation-length clause is in
> concepts.fm, the mode parameter header in par-mode.fm.)
> 
> So a drive that holds more than 16 bytes of mode page data, asked for 16,
> answers "here are your 16, I have 1024" - and that is correct behaviour,
> not a malformed reply. "size > sizeof(buffer) -> -EIO" turns it into a
> failed O_RDWR open of a working MRW drive.
> 
> Possibly the quickest check of all is that the kernel already reads the
> field this way. sd_read_cache_type() asks with a small buffer on purpose
> and uses what comes back to size a second, larger request:
> 
> 	/* that went OK, now ask for the proper length */
> 	len = data.length;
> 	...
> 	else if (len > SD_BUF_SIZE) {
> 		sd_first_printk(KERN_NOTICE, sdkp,
> 				"Truncating mode parameter data from %d to %d bytes\n",
> 				len, SD_BUF_SIZE);
> 		len = SD_BUF_SIZE;
> 	}
> 
> A reported length larger than the buffer is the expected case there, and
> the response is to truncate with a notice rather than to fail. And
> 3d676e458fe0, the fix for this same bug class in scsi_cdl_enable(), made
> exactly the split this patch makes - clamp the length, reject only the
> offsets that cannot be satisfied:
> 
> 	avail = min_t(size_t, data.length, sizeof(buf));
> 	if (data.header_length > avail)
> 		return -EINVAL;
> 
> One more thing about the shape of the fix rather than about the spec,
> because it bears on what you forward. Bounding only the offset is not
> enough, and I measured that rather than assuming it: I built that variant
> deliberately and ran it on a kernel without KASAN. With desc_length 14 -
> the reply shape Jay's reproducer uses - the guard fires, "cdrom: failed
> setting lba address space", open fails EROFS, and no MODE SELECT is issued
> at all, so the published reproducer passes. With desc_length 0 the store
> is in bounds, the guard never fires, and the guest still dies:
> 
>   cdrom: sr0: mrw address space DMA selected
>   Kernel panic - not syncing: stack-protector: Kernel stack is corrupted
>   in: cdrom_mrw_set_lba_space.constprop.0+0x139/0x140
> 
> because cgc.buflen = size is what sizes both the MODE SELECT and the
> residual memset at the end of scsi_execute_cmd(). Both patches in flight
> do bound the length, Jay's included, so this is not a criticism of his -
> it is only a reason not to drop the size half if the compliance concern
> makes it look optional. Clamp it, don't remove it.
> 
> > Can I ask about your methodology out of interest, and how you found/noticed this?
> 
> Nothing exotic. It started from 3d676e458fe0 ("scsi: core: Validate MODE
> SENSE lengths in scsi_cdl_enable()"). That is a device-supplied MODE SENSE
> length used against a fixed stack buffer, and the obvious question was
> whether the same pattern sits at the other call sites. So I went through
> the callers of scsi_mode_sense() and cdrom_mode_sense() looking for a
> length that comes out of the reply and is then used without being checked
> against the buffer it indexes or sizes. cdrom_mrw_set_lba_space() has both
> of them in four lines, which is how it came up. (I had not seen your
> thread at that point - Jay reported it first, and that is the record.)
> 
> The checking is done with an emulated device rather than hardware. A
> usbredir peer written in Python - no binaries, no firmware - presents a USB
> CD-ROM to a QEMU guest, so every reply the drive makes is chosen by the
> script: INQUIRY, GET CONFIGURATION, MODE SENSE, including replies no real
> drive would ever send. The guest runs a KASAN kernel and a single static
> init that opens /dev/sr0 O_RDWR once and powers off, so a bad access is
> reported with its frame layout rather than guessed at from a crash. The
> same rig runs the conforming reply as a control on the patched kernel:
> that arm selects the address space and the open succeeds.
> 
> The honest limit of that is worth stating, since it is the half you care
> about. It is an emulated conforming reply, not a conforming drive. I have
> no MRW hardware, so "the clamp does not break a working drive" rests on a
> reply I wrote to be conforming plus the spec wording above, and not on a
> real one. If anyone on the list has an MRW-capable drive, a single O_RDWR
> open of it on a patched kernel would be worth more than everything I
> measured.
> 
> The reproducer is yours if you want it, and Jay's: about 600 lines of
> Python, an 80-line C init, two config fragments and four shell scripts.
> No binaries, no disk images, no firmware blobs. It needs
> qemu-system-x86_64 with usbredir and a kernel tree to build against, and
> it is parameterised on both length fields, so the conforming reply, the
> over-long one and the malformed one all run against the same kernel.
> I would rather send it off-list than post a bug-finding harness to lkml,
> but it is small and there is nothing in it you could not write yourself in
> an afternoon.
> 
> (My earlier message in this thread went out under a different display
> name, same address - sorry for the confusion.)
> 
> Regards,
> Hoa X. Nguyen
> 
> -- >8 --
> Subject: cdrom: Validate MODE SENSE lengths in cdrom_mrw_set_lba_space()
> 
> cdrom_mrw_set_lba_space() uses length fields returned by MODE SENSE to
> place a byte in a 16-byte stack buffer and to size the MODE SELECT that
> follows. A device can report a block descriptor length and a mode data
> length that are both larger than that buffer, and neither is checked
> against it.
> 
> The store then writes a device-selected byte up to 64KB past the end of
> the buffer. cdrom_mode_select() can send up to 65537 bytes starting at
> the buffer, disclosing stack contents to the device, and the same
> cgc.buflen reaches scsi_execute_cmd() as bufflen, so a residual reported
> on that command zeroes stack past the buffer as well.
> 
> This is reachable from cdrom_open() -> cdrom_open_write() ->
> cdrom_mrw_open_write() for any device that advertises MRW write support
> and is opened for writing. On a desktop host a removable-media
> automounter supplies that write-open, so no userspace access to the
> block device by the attacker is required.
> 
> On upstream commit fe6ff8d5d675 ("Linux 7.4-rc5"), a build-specific
> QEMU/USB-gadget proof executed an attacker-chosen command as uid 0 and
> created a UID-0-owned marker, with KASLR, SMEP, SMAP, the stack
> protector and IBT enabled. The same chain was repeated against a
> distribution kernel on physical hardware.
> 
> Reject a block descriptor length that leaves no in-bounds byte to store
> to, and clamp the MODE SELECT length to the buffer. The mode data length
> reports what the device has available rather than what it transferred,
> so a conforming drive may report more than the 16 bytes that were asked
> for; clamping keeps those drives working while bounding what is sent.
> 
> The issue was reported first by Jay Vadayath, and was independently
> found during security research at OPSWAT Unit 515, in an audit of the
> device-supplied MODE SENSE length fields reachable from cdrom_open().
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Reported-by: Jay Vadayath <jay@artiphishell.com>
> Closes: https://lore.kernel.org/linux-kernel/20261111224541.56371-1-jay@artiphishell.com/
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Hoa X. Nguyen <nxhoa96@gmail.com>
> ---
>  drivers/cdrom/cdrom.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cdrom/cdrom.c b/drivers/cdrom/cdrom.c
> index c717e35ea2af..317816e6eed4 100644
> --- a/drivers/cdrom/cdrom.c
> +++ b/drivers/cdrom/cdrom.c
> @@ -555,7 +555,8 @@ static int cdrom_mrw_set_lba_space(struct cdrom_device_info *cdi, int space)
>  	struct packet_command cgc;
>  	struct mode_page_header *mph;
>  	char buffer[16];
> -	int ret, offset, size;
> +	unsigned int offset, size;
> +	int ret;
>  
>  	init_cdrom_command(&cgc, buffer, sizeof(buffer), CGC_DATA_READ);
>  
> @@ -570,8 +571,14 @@ static int cdrom_mrw_set_lba_space(struct cdrom_device_info *cdi, int space)
>  	offset = be16_to_cpu(mph->desc_length);
>  	size = be16_to_cpu(mph->mode_data_length) + 2;
>  
> +	/* the device picks the offset, so it has to land in the buffer */
> +	if (offset + 3 >= sizeof(buffer))
> +		return -EINVAL;
> +
>  	buffer[offset + 3] = space;
> -	cgc.buflen = size;
> +
> +	/* MODE SENSE reports what is available, we only read this much */
> +	cgc.buflen = min_t(unsigned int, size, sizeof(buffer));
>  
>  	ret = cdrom_mode_select(cdi, &cgc);
>  	if (ret)
> base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
> -- 
> 2.54.0
> 

Hi,

I will do your message the due diligence it deserves and examine the
spec in greater detail myself at the weekend. That said, I have the
distinct impression I'm conversing with an LLM here. I'm sorry if I'm
wrong on that, but the volume and tone of what is being presented
certainly gives me that feel.

I have no issue with you using it as a tool if that's what you feel
makes you productive, same as I don't have an issue with the original
patch from Jay either. I would ask that the replies/messages to me be
kept short and to the point though. Many thanks, and I'll come back to
you (and Jay) once I've looked into this in more detail this weekend.

Regards,
Phil
