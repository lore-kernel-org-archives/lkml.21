Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719483;
	b=RLtkQFypX1gvGN/dgffwmBOECX5PrWVeE5DJy7Hao6uCA8rAKgfOVvMpOmVwnd+Y3Z+1
	 BQM3O8U0KjhRa+cl+6dKVtPiDAEf2Xh6GPqA598ClzLu4tAjPmy09VjUboT2RbWiRtxwV
	 O28Ry1Z8AGceCjmg7820znkb+7gQAuHruZ1N6T9/If+bqCGUJS1WJP/3TmC/Xjn+2L/ww
	 43+5X4xJBgRiD4tLJyXV0/WDnzWhMA/lklKOtt3KeB1TYpU+bDfgorc33mJeH69ovDx4P
	 qSIiKqid4xIQ0V4J3oUv1QdAPnDtD5oW8vpwcY8yqik2yPjZPRmsIUqe9/ffzFzWDIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+e6MAWM2zHsJuiyecAz8SXo2W2UPBwha2MhYs9mDHM0=;
	b=2Mfs7IgdmhjOgcavSixSHvQsVTiaVrM5iQVJ8SDxRHxs7zbXVTR9Xznpt0BL5ytlUGsR
	 MeKHuj5NYjUj3vKqShpDcfZXQAcoE0efL9M75kWDZ5C9+CxqMXmt5piB95US105ElWrRS
	 X7Jxr9MSoN+qmwJC0mTsTa/eJbIMimsX6kqHBoUGnwy3WpqfQkSzB3taqZjbsO/bs+KNZ
	 laqS98WgGkbwYhK895TEdtu6XbPlhE9GmXJ08v1iCaQQwhkKT5PGLKdBu8kv4554+MxHF
	 wMzE5KqtwLbid/ZcjRHa5EtkN2rpe5/Wfmeyq5HbhPFzM1suGy+tCG1Pu1Szwahr0BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=us6l4uCW;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92EDC606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92EDC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=us6l4uCW
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso1761411a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 00:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796719482; x=1797324282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+e6MAWM2zHsJuiyecAz8SXo2W2UPBwha2MhYs9mDHM0=;
        b=us6l4uCWo2Hlhognll2WAbe1YABVoqquIAO8AkffQboQrG15Hl+dwMSbLh/W+A0Rrg
         5xQgrMatHA1KhuuKi000VwSOX+zRfKKmzuGSW4gcliOc2y8UDDxesdwBXgOJ0I2zKxg8
         WpcC/h058Lx8z7D2+AtpJmyRFMJIei/ZJpfjikbIFFSkKZfg5hUoN5ifVNy15h9UiQgk
         r/3GRaVqGSuDNwfhzFO7KdlS5sC/EZCV0AlHaIvzGKl3cWI2I2MXtJo5FBbnYZbbPKgv
         tQsi4WOqYQKJ1yXO5QIlSvCBccZXqjiL8NxJq9XbzJWrsoVuJN60Bffl1VMwwSgoBilM
         ZgyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719482; x=1797324282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+e6MAWM2zHsJuiyecAz8SXo2W2UPBwha2MhYs9mDHM0=;
        b=qq2wj/Lp2iAx1YWo/8h2l+nfet3Nk5k6WJkNGbAcfUaDMt3dlPk2Cpid8s9DLE1qyx
         34ViMOR7sbI7qTEp27EWFcPKgFz3Oqq/FCDJiGGWUmmQTVAt0tPi96arhisUsYHRCqvW
         UTUCIoOu9F+jxgybg9jOyr7Bd7fwsnTjxVUakFzaWf50Rtw4zOymsZ1uFzTKfrXX8q+w
         yWtHYsVuyts1R5EXCJ+A7SZvU51cRkNI0t4Yiu5CovFGOUCoK81AzcNUyqt8LDAx9KAA
         GNdxBPauxQMxXrtKP8c+F1BUS32SRHYbmB9TXKLF0oYVw5kmlIjsdVRwsof3qNv3Qzew
         d1eg==
X-Forwarded-Encrypted: i=1; AL+hErF90ZiNT67EjrInFt58iPPE1UfoMxkX7tVYxJkXvlpciglf1lmjxr/14RkERlTBxHtv1Ae0myhq4KTXLOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkV3WhtChI0zcJHbzMaH0dw67m9hePPdPxmHIWVnHuDirT3QDt
	dOFpF+5uz0kwDx0dZ1SL34ne8nyzxkPbFTSoc9fgWNpYZNczpmzjtXmjNZvKcTHqlTQGYA==
X-Gm-Gg: AZFdTZcJ/FuzXqIKYxHIi0j73j2qGx3D+pnd6qbUKDkUp1ubw1sB2fKic7ULxcNh92T
	slnQGpUFLCT220w7aaaJTsZfYmPnFgMY3Ua+/kBKph3ai8lziQSkJRo57cvyVgLAaJpUV8JgX27
	4DGVHEvbuXQi0m3XbQN6bzPprHCoPREexoS5HCIDyRU46iFXtlAjLaU3fyMkLpLWNEEN8X07rX4
	r7DpWDfl1d31x5af/+mMHNcEWL9NvcWxozVh9mSZI9dt0Ar7ZkXhWQ1wxophrnNf3WRICBbCtF8
	ViNGxiWYY7OgqU4Qbabvlm/VxgGo9pOCMicjZWGm5lu03mQh6DMU6qO4pUr5aqQHydMVN2HVBFI
	dmKF++2eZB8FRhYD82GrmGMynDwdQx+MVpWGAEG732XFTGuI8zMreWrIpTN4tKqsrs4c1h68qt6
	n4JXO9wiwWk+K/FRxkUdtPuNWLm5k3XH5vt079jFbSX7TCe5Fnx4+1otSfuYXDuf3ihkf1jQkX4
	DmwCvx0kN0I2g4abTTtSWjWcFsKUtlcjdvss4KkeSAP/KqKDKGweh+V7JGjvtNk6tYU/MpGcbqG
	vyBbbUrHDY3RPSo3I+p1onUrfO8ejXc4zx+ldK5Zi9idIP2S
X-Received: by 2002:a17:90b:5544:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b5e05d618dmr11951922a91.18.1796719481671;
        Tue, 08 Dec 2026 00:44:41 -0800 (PST)
Received: from LMmOS-ACMY47NJV27 ([187.15.100.92])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f00f0d3sm7613352b3a.4.2026.12.08.00.44.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 00:44:41 -0800 (PST)
From: Haruna Genri <nxhoa96@gmail.com>
To: jay@artiphishell.com
Cc: phil@philpotter.co.uk,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] cdrom: bound the device-supplied offset in cdrom_mrw_set_lba_space
Date: Tue,  8 Dec 2026 15:44:36 +0700
Message-ID: <20261208084436.71569-1-nxhoa96@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261111224541.56371-1-jay@artiphishell.com>
References: <20261111224541.56371-1-jay@artiphishell.com>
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

On Wed, Nov 11, 2026 at 03:45:41PM -0700, Jay Vadayath wrote:
> cdrom_mrw_set_lba_space() issues a MODE SENSE(10) into a 16-byte stack
> buffer (char buffer[16]), then takes offset = be16_to_cpu(mph->desc_length)
> straight from reply bytes 6..7 and does buffer[offset + 3] = space.

Hi Jay, Phil,

I arrived at this same bug independently while looking at MODE SENSE length
handling after CVE-2026-98232 (commit 3d676e458fe0, "scsi: core: Validate
MODE SENSE lengths in scsi_cdl_enable()"), and had a patch and reproducer
written before I found this thread. You reported it first and that is the
record - this is not a competing submission. What I think is worth your time
before the patch goes in:

 - one concern about the size half of the check, which I believe will reject
   conforming MRW drives;
 - a patch in a different shape that avoids that, if you want it;
 - a second, independent reproduction, including a physical one: the write
   driven through to arbitrary command execution as uid 0 by a real USB
   device plugged into a stock desktop, with nobody touching the machine.

Independent reproduction
------------------------

Mainline 36727e33dc6a, 1 vCPU QEMU, emulated USB CD-ROM over usbredir,
KASAN_STACK=y, triggered by a single open("/dev/sr0", O_RDWR):

  BUG: KASAN: stack-out-of-bounds in cdrom_mrw_set_lba_space.constprop.0+0x177/0x210
  Write of size 1 at addr ffff88800129f6d9 by task init/1

with the frame reported as [32,96) 'cgc' and [128,144) 'buffer', i.e. the
store lands at offset 145, one byte past the buffer. Same site, same cause.

Two further observations that may be worth having on the record:

 - Without KASAN the same input is caught by the stack protector:
   "Kernel panic - stack-protector: Kernel stack is corrupted in:
   cdrom_mrw_set_lba_space". So the bug is not KASAN-only.

 - The mode_data_length path is independently reachable. With desc_length=0
   and mode_data_length=65535 the write is in-bounds, but cgc.buflen becomes
   65537 and the device receives 65537 bytes starting at the buffer:

   BUG: KASAN: stack-out-of-bounds in blk_rq_map_kern+0x30b/0x3c0
   Read of size 4096 at addr ffff88800129f6c8 by task init/1

A concern about the size check
------------------------------

> +	if (offset + 3 >= (int)sizeof(buffer) || size > (int)sizeof(buffer))
> +		return -EIO;

The offset half I agree with: if offset + 3 is outside the buffer there is no
in-bounds byte to store to, so refusing is the only option.

The size half may regress conforming drives. MODE DATA LENGTH reports the
length of the data that is *available* to be transferred, not the length that
was transferred. We ask for 16 bytes; a drive whose mode page data is longer
than that reports the larger value legitimately, and "size > sizeof(buffer)"
then returns -EIO. cdrom_mrw_set_lba_space() fails, and with it the O_RDWR
open of a working MRW drive.

Clamping instead of rejecting keeps those drives working and still bounds
what is sent, since only 16 bytes were ever read in:

	cgc.buflen = min_t(unsigned int, size, sizeof(buffer));

That is also what 3d676e458fe0 did with the analogous value in
scsi_cdl_enable():

	avail = min_t(size_t, data.length, sizeof(buf));

I measured both halves on the emulated drive, four relevant cases:

  kernel     desc_len  mdl     result
  unpatched  14        1022    KASAN write OOB; MODE SELECT sent 1024 B
  unpatched  0         65535   KASAN read OOB; drive received 65537 B
  clamped    0         65535   no report; buflen 16; space selected
  clamped    0         14      no report; space selected, open succeeds

The last row is the case I could not test on real hardware - I have no MRW
drive - so it is an emulated conforming reply rather than a real one. Someone
with an actual MRW-capable drive confirming that a clamp does not break it
would be worth more than my measurement.

Exploitability
--------------

James Bottomley made the bar for this class explicit on linux-scsi last July,
reviewing one of your sd.c patches:

  "Malicious devices aren't usually part of our threat model [...] There is
   an exception for USB devices because an arbitrary evil maid could plug one
   into your laptop, but the usual threat model here is unassisted data
   exfiltration or login bypass, but because of the performance issue, you
   need to demonstrate a viable exploit."
  (df13ec87ac9b28e3b0a2d9eb26477e276ff0278a.camel@HansenPartnership.com)

For this site that bar is met, including on real hardware rather than only
under emulation.

The device is a Raspberry Pi in USB gadget mode presenting an ordinary
multi-LUN mass storage device over a plain USB-A cable - no hardware
modification, nothing a user could distinguish from a memory stick. On a
stock Debian 13 desktop install, with the machine logged in and otherwise
untouched, plugging it in produced a root-owned marker file written by a
command of the device's choosing:

  /tmp/<marker>   root:root   uid=0(root) gid=0(root) groups=0(root)

Nobody typed anything, no local account was used, and the only user action
was inserting the device. The desktop's removable-media automounter supplies
the O_RDWR open of the sr node by mounting a filesystem on another LUN whose
superblock names that node, which is what carries this from "a device can
corrupt kernel stack" to "a device can run commands as root".

I would rather give you the real numbers than round them up. It is
probabilistic rather than deterministic, and the figure that matters is the
physical one: on the bare-metal desktop above, 3 of 9 insertions produced a
root-owned marker, 33% (95% CI 12-65%). Each insertion is one plug of the
cable, decided inside about three minutes. An emulated host controller gives
roughly 40%, so emulation is not flattering the result here.

None of this changes what the fix should be. I mention it only because James
asked for a viable exploit before treating this class as more than a regular
bug, and for this site there now is one.

Offer
-----

If any of this is useful I have, and can send privately on request:

 - the QEMU/usbredir reproducer (python plus a small C init, no binaries and
   no images; config fragment and build scripts included), parameterised on
   both length fields so a conforming reply can be run as a control;
 - a patch in the clamping shape above, build-tested and checkpatch-clean
   against 36727e33dc6a, if you would prefer that over the current -EIO form;
 - the end-to-end exploit demonstration, if anyone wants to see the evil-maid
   case rather than take my word for it. That one I would send to maintainers
   only and not to a list.

Happy either way - the important thing is that the write is bounded. I did
not want the size check to land without the available-vs-transferred point
being raised, in case it bites someone with real MRW hardware later.
