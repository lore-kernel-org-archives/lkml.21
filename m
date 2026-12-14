Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283855;
	b=e/z6hWX1TJv34wHNLSPGjzbN/KMXKkOwVXNsboSGrKAOGaG08j8fWkQIR1EwiHXIrwaL
	 BU6/tZPPSzH/j4ebh/OnIjfJaXUy1DbFjbouFRtPLfG8LiFvb7KcN8an2wOavpb9/LCSn
	 n8dqeMuJNrcb1hIjtep8p4r9JN83WMXo5JHXTnoaU+Ct623nosL34cgy/jgyatQhPewHo
	 KvYUQAMvCQmVzd7w9X3ettaX875lOguGYKxvOV+RXEcI/ruVXvZupJHR0JcwGEIQIamrr
	 4uN3JpLYmU+TxxEmsoaNTVVceC57i0BZcI/ggN8mq9aajo59VCmBjR0t/i2Z1Su37ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283855;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=J3ih/tFix7W6Hr6uSMHOwFHlq9uXiW/a2GGb/7mtOH0=;
	b=q3tybojjaGIYpsP+gfO5o7y7/dc6x0XdIyK//+Ri27ML/7j0qtIep3GDhbkfGPgv28uU
	 UeW+Y/dH/AO/MpkhW+5lSZVUtE9Izyc4Ak4LXPm3dHNv1fwCZbm/vrbHvQwVMeeB4Bkow
	 vfZd7pEeANkJ9TFnciHZqOfpLI0woyEwUJjcnrLZyoRFJ0xF2thbvbbVhzn8EZrd8UkuQ
	 mX0S0w3H2caXDXiZh4Sstvai1y3D4QC7e/D7bUTb1js9glYt/MpfPnoOr2fr7KkAIoe+N
	 eneyih/OBIcVpHAeYw+yxzx+uhsZuDoOPY8ITERbiU9gsqHSu1d7ClJLpyRyuX6/RRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Dt+48jUP;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01425606A31D;
	Mon, 14 Dec 2026 21:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01425606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=Dt+48jUP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=J3ih/tFix7W6Hr6uSMHOwFHlq9uXiW/a2GGb/7mtOH0=; t=1797283854; x=1798493454; 
	b=Dt+48jUPCY1P89M6jf+hFC2r7yOEZMTRuSKx4GTkrYyGThmQjoqGyviu6t+GuDhDi7YiQN+Dust
	Z3FowXKsyDGTkSaGn8Q8WnMAdcGcjFUQfXVZVvtjHPG7Pc3UvIxzIH2bVPNSyPvpoEzGqpcE1E95T
	QtVAvMJW6Lvbb2zGZMo9fhn4dyZ8SND6hYxy0O6r6SsPyHUmeFQ/V1rqDSf3Ofz1asoKwonBqFb+l
	rf5sSlL0AgQd9oNRvkqHNOJc8GwsNeJc1AEmn0Rgl4jAE61A5gjhmRnj8g7KUjU9j8Wcu6xisW8bV
	o+gs+PpTcT2TrsT+uf9nX4Na8I7onk+Gxn0Q==;
Date: Mon, 14 Dec 2026 22:30:48 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Bitterblue Smith <rtl8821cerfe2@gmail.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>, linux-wireless@vger.kernel.org,
 linux-kernel@vger.kernel.org, hns@goldelico.com, pkshih@realtek.com
Subject: Re: [PATCH RFC 0/7] wifi: rtl8xxxu: add SDIO support
Message-ID: <20261214223048.73385bef@kemnade.info>
In-Reply-To: <86fef26c-dc51-4f2a-907d-142e7a7d9754@gmail.com>
References: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
	<86fef26c-dc51-4f2a-907d-142e7a7d9754@gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 20:06:51 +0200
Bitterblue Smith <rtl8821cerfe2@gmail.com> wrote:

> On 14/12/2026 18:04, Andreas Kemnade wrote:
> > Most of the code can be reused to support SDIO cards with the same
> > chip but having s in the end to indicate SDIO instead of u for USB.
> > There are several SDIO chips which are only supported by out-of-tree
> > drivers. This driver seems to be the most promising place to add them.
> >  
> > As an information source was
> > https://github.com/jwrdegoede/rtl8189ES_linux.git
> > used. Testing was done with the Kobo Clara HD. containing
> > a 8189F. In the the above-mentioned driver it is treated as equal
> > to the 8188F. Tested was association with a WPA3 accesspoint and an
> > unencrypted access point, iperf in both directions, system upgrade,
> > pings with differnt payloads.
> > 
> > A RTL8188EU stick was used for regression testing, Performance
> > was comparable.
> > 
> > Regarding firmware: On the Kobo Clara HD the linux-firmware file
> > rtlwifi/rtl8188fufw.bin was used. No hint about using different firmware
> > on USB vs SDIO variants was found in the above-mentioned source.
> > 
> > Development process:
> > Initial implementation was done using ChatGPT under the author's
> > supervision, pointing it to the above-mentioned driver, the commits
> > reviewed, After that some manual bugfixing and rework was done. Final
> > commit messages were written without such assistance.
> > 
> > This is RFC, before any further cleanup I would like to know whether I
> > am on the right track and SDIO is generally accepted in this driver.  
> 
> rtw88 is a better driver and RTL8188F is pretty similar to other chips
> it already supports (RTL8703B, RTL8723B).
> 
I had my head into 8188f.c, so I am practically producing derived work
of it. rtw88 files have BSD/GPL dual licensing. Is there any policy
requiring that for new files there?
Or will I just run into a massive backend and the only
solution would be to duplicate that driver and strip off BSD licensing
in that copy?

Regards,
Andreas
