Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786524;
	b=FljGaiLNqSsBPhDP03JUQpd1s692F9bNYTSLuDoYzlm7e+9fiysOh1WHMD9hF1UrZRRU
	 058eIqn8mDCvSKfIqgeifMU09WVBDonhQ7qy7pGHdABViTvlFlW+7y4v1Yb1tDMc8qgmM
	 ROlGmuBzRSuj62DrQBEgpphmReoB7I9syLYm8cTwC6uT7ukdj/5nxxixnDO4WMZOPygkL
	 BaYTwBYr0ogIs4dhflgH/wOrtr4OYnNMvUINqlEADYEItprsiX3wDEyGL1iomZMWNyX4/
	 tNucFZQsHkBnJPpq042rKspsJgW2dzp6M9/LrfOvc4O4TYFP58Dw+Xt+r6/sQjNFMXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=NYrNrxZjEyj2/rP3YtwR2eDoryp426rY+aUHw0+nROk=;
	b=p+ERtqe/aii5UDcHxsA/NcqHtzdVjV1FJYKEtR8OofsbxTyrjxf79N9egKd8zQu8qlv2
	 DZVIl/77bqd6UKhMxu0mIpX04JSp8Lir3KMRxdi3ibtqvigsQslUG5NfsvHn5HJ/toZ5w
	 QN57sLu/HpybU/vj7eJgBHrsRj/09hMUNSMhY7Xna+RvNUqX5UVVKhCzXdiMDyNDqFmLp
	 JrWKSwSJLlKn5L+GGPIzcJPryA77ipyrY4rBqsUgvbgcKA6OxaUG1xvS2QKXjf8tH73Ny
	 wGM9goGDkuMJUJMz/G4sYq2xM+2ndML12qBUGyeVMRdj3wbOlYUaYKkU/Buqo06Y6lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fSMFUc3M;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4888E606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4888E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fSMFUc3M
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso654825eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786523; x=1797391323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYrNrxZjEyj2/rP3YtwR2eDoryp426rY+aUHw0+nROk=;
        b=fSMFUc3M8cMR/M5WDDfAapWqQoYavuozjTNN4Pf4G2bGgKm49ftK3phLt2+iznP/L+
         4DBuxKenvq8Vk/hI9ru5EYcXaPLJNp5lgSZHknR+pHRZXd4V46DdNSKjFJUJ0sL4T95c
         Ask7OCKGT2shNCnEifByHWfe5l6dA+hYAi5RqEd8WQwBHwFk97SkUcGNpwI0zeVVbXtU
         DUDTaBiSyyTCTDOD7uQ7Zp9RuLhM/PwjlrD7sqMc2rHMKwUFRm74Yw6U2LrM/Q04ShsX
         Ed3QU2cqBzNfps6bE1/CmqeKGiDdrJMjn5yO9df3sOfJaFtw8siKj8rfnUZ8t7sOGzrK
         KeHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786523; x=1797391323;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYrNrxZjEyj2/rP3YtwR2eDoryp426rY+aUHw0+nROk=;
        b=IyjV1yFiBaPMMATQtgJQ3xEOpSqasjraAhTIKsG4bifwGqV+5IYUnKXsw0gig3SjZp
         D0wQ01CLyWqK59VeysOF/ibYBONFo300umh+7AD6/oX9Qo9mO1FZZuISFneef59W4qqP
         KyrbBZFhYAkFSrFDIpO4SX8lLEzsQF5vkglAjN07Xim0dR2tLOBF/0LMq2G5x22kWS0M
         jAeKUwrWM8d/20n63ALGUQ+MmgKIgExejaqZ0UhyoHaGMH+6NILzfCzU5KGezZoHXgyp
         0lpLJZ42Vix19CNcU4IcLP06QRm34P/pzhAPLJbXiq540KqNDSyKq/YO7m0ktdK+JHN6
         JxgQ==
X-Forwarded-Encrypted: i=1; AL+hErHNNqDD7grvABQAZWXQSG54xMyhnGEq2bTuB7/KLyUHs6TpZlTvT5mmISVPRqefhQxwYPNJBS5kx6/LDAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsKp+g4wiuK8ZWWMvC4qyTi4gPGlsJAUISNXFuAQgK8uAM81uC
	Zhp6c7QPMuvWXb5iTKu2m7jsntW84ibSsSXbkGXY0/B3qR16Qetp+T/pu/hF7CtCodI=
X-Gm-Gg: AZFdTZdmvpUKheAiIoI+Y5GP57nWFscK593LDyXAxam1ZKmlih20td0MIF0Tqy5TyWC
	JXHYxgHoHHPplVpb6h5Yq8+hTpMXJXnyfUXXNq1WhktUzHgtd0XwBhhz9I0bzZTBdokn+Uo1hlu
	mFI5PHEGAsJ84GtjXjOrgjWeAWAgN3TVxzkITOAtQM2miM/fBTdp5dBMLO1uxlnYV7beSF6gFGq
	hZ1EDrqdO75UjdvMVStfGEk+49pHArU2itv/B48JQw1AS7UdixhoUQ9HyOxmjehJanMqjJcZ0HK
	L9i/4Y9WJmhUQXmHxIe/Q5LiN7Paj8PNz/pc4hvsvxKoP2UAZoj6Po0goC4+Q+aQS4sk8AYCGZG
	+msJcjt+NPGB+coBqge9ASeMTOomU9j0u+vLJVV4iLAxnngbJmF75ILE9XkP9HXxid2u0uZFhuq
	g6/hccwhNReVz/5CpRLZc2zYH+6PzHn82AKxGhd0/AzHG4z94Qhel9B1WWPgysrkkRGjds8/oaj
	8B3v+WjRbLPiwH7agfPFzeuF4O2N2ML9CIy13HtISoOqhGe/Yaz4ZLFBw/MGKcxkwXfEPoN/NPo
	WQOpiBpL22qXL6zGhpr4i6M6ub/Gwk7oLVMLgOJsPJ6EMQn++CbmDJaWOr7fEtnRN8gBLz8TQ23
	pWl5z0HluClhWqiqka+TwgrsGDazuCSPptdcfxcdqXh1iFAAO
X-Received: by 2002:a05:693c:69c5:b0:386:d2a2:135b with SMTP id 5a478bee46e88-389bc40ca7fmr1348758eec.39.1796786523267;
        Tue, 08 Dec 2026 19:22:03 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:01 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Ming Lei <tom.leiming@gmail.com>, Sandeep Dhavale <dhavale@google.com>
Cc: kernel-team@android.com, stable@vger.kernel.org, 
 Ming Lei <ming.lei@redhat.com>, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261207223647.472703-1-dhavale@google.com>
References: <20261207223647.472703-1-dhavale@google.com>
Subject: Re: [PATCH] ublk: set BLK_MQ_F_STACKING on tag_set
Message-Id: <179678652140.15559.2925310393557682058.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:01 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Mon, 07 Dec 2026 14:36:46 -0800, Sandeep Dhavale wrote:
> ublk_add_tag_set() currently omits BLK_MQ_F_STACKING from tag_set.flags,
> so blk-mq registers every ublk hardware queue on CPUHP_AP_BLK_MQ_ONLINE.
> When the last online CPU mapped to a hctx goes offline while requests
> are still in flight on that hctx, blk-mq waits for all in-flight
> requests to complete before allowing the CPU to go offline.
> 
> Because ublk requests are completed by a userspace daemon rather than
> hardware interrupts, the daemon may be unable to make progress while a
> CPU is being taken offline. For example, on Android systems where
> snapuserd uses multi-queue ublk to serve virtual A/B OTA snapshots,
> system suspend freezes userspace (including snapuserd) before
> freeze_secondary_cpus() takes non-boot CPUs offline. If an asynchronous
> read (such as readahead) remains in flight on a non-boot hctx when
> userspace is frozen, taking the last CPU of that hctx offline stalls
> waiting for the frozen daemon to complete the request until a wakeup
> event occurs or a hardware watchdog resets the device.
> 
> [...]

Applied, thanks!

[1/1] ublk: set BLK_MQ_F_STACKING on tag_set
      commit: 4fb9a1b3c51d390d76ddcddf175a48d4423db883

Best regards,
-- 
Jens Axboe



