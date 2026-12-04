Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390719;
	b=vT8wMFwaBzhKk4WshKQt8zDq+XxlcG62CZoBckYuEXqEVJsWINAxlOb2ENAEGwioBaql
	 G8yrCQmR7Ywera3KpGJ0DeItSfGm/XZm0R6ed4yMtcbDRJSIMQo+TII9btdIa7wyZesas
	 4yiSXJLftofFUzuPZNgjlopcgWWh7HOcchiiT9FvrkIJG/9MCuILlenitVjDlh6oJ13mS
	 K4RKGlc6VP1CAF0hA25hNe4e3fOG+NY9E849krTRg+T/xQfgI2qTIUmkuNTwEDkbAhGcj
	 BoaCTx0qQW9rhG89ZiUHzKoWb72T5nbN1sFoNPsZfrlGMYCuQC6wj7GwchHx4fyGvKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390719;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=wei2AoAUF1xricii5h2E1De/UGaQ+qytmgUZDulgpfk=;
	b=IlvilPmWvp/N735BkN3+ZHWQ+/R1MeXxCYKsFVPN87/bQdfmtyRybcVc9IewCbSWtl2X
	 3P0QZ9/FImWp77AT/JfmIjsSiRND5r0LyKa0qxs79TymIPVg87JYUoTy9BXEJmiVTbcSd
	 kl/2mTURAylksFRVxhbLot+PnK1hNyrISXvr2PgAW2c9Znl7DAQ70RiUKCGduTylvjVwO
	 /947oNfVJt03XuJlNzWF62mcORT2XCnoFoRw6oR+KEkS336H7Ct+3ENRpm0a2edGPGob+
	 kL4j0ks9AvOQYRwNxVh75inZdNCRMWz61wi5DjVLR383xuM8l0TL0/2ZxC4y83ogO/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2101D606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2101D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-86303784a96so971158a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:25:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390718; x=1796995518;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wei2AoAUF1xricii5h2E1De/UGaQ+qytmgUZDulgpfk=;
        b=SwvJ80o9ZPIe09VkplE0tLP7YWj3B2xfICFgYcmBYOI5hEHN+g9HADOJvAzd2TbaUw
         NVHHESFr4chRadobanBdlqf9owf66L90GK6UkhQ3bAhHPJllLghDSCYKY+5PAm6fGrha
         0esYPw9tZUCJGTejNan77P0Rbh/9BqU45BsD2cS6bJ+EpPpw19o1uxXjloqJ+wEu05np
         i0qZ5FrX6++p8v2hXc3pJ3+2OJcImIRNn0ppI/LHqOLL5S03H8pBg/KYGvawz68AebrX
         OqdkSQ5uwk85ZMOxVrFEtBHQLm5TRW4qchRNOc6ruiDFNtjo5aOffmkOtU+nsdVb11g1
         9ZTQ==
X-Forwarded-Encrypted: i=1; AL+hErFC+9P0Qth3zUOzETG+SXicXyKZU6gqYrRxGnuZXqxy0g1CRBdD5lA9lxOiKcoCrR0+vmqxkpRh/DhY71s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lW884ylr3neJ9+B+vx8GQ5Mv7zYlVPHLEHzcmUknypTY0Kf7L
	aTbGWRy70TsEx3wxXQPfntmQ5pKy1yp+I+6+YLbkgXkgjPZX3WDkpWloPQc7emG2D4W85QD1aeL
	uleofINzNTx1izHPL6gCMRPgo2ruU46UEywmxH+LAlNx5JgOGgA3/PmNhC/U=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:16a4:b0:71a:e7ba:8ae8 with SMTP id
 006d021491bc7-71bf1ad563bmr1542773eaf.1.1796390718197; Fri, 04 Dec 2026
 05:25:18 -0800 (PST)
Date: Fri, 04 Dec 2026 05:25:18 -0800
In-Reply-To: <axK_IVn7NOPkxesm@user>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b12bf3e.22b41460.29d412.0209.GAE@google.com>
Subject: Re: [Intel-wired-lan] [syzbot] [intel-wired-lan?] UBSAN:
 shift-out-of-bounds in e100_eeprom_load
From: syzbot <syzbot+e0abb1d45ac291ebebeb@syzkaller.appspotmail.com>
To: pavankumaryalagada@gmail.com
Cc: pavankumaryalagada@gmail.com, syzkaller-bugs@googlegroups.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> #syz test: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> diff --git a/drivers/net/ethernet/intel/e100.c b/drivers/net/ethernet/intel/e100.c
> index 29960762e64a..1f7578fa402f 100644
> --- a/drivers/net/ethernet/intel/e100.c
> +++ b/drivers/net/ethernet/intel/e100.c
> @@ -744,7 +744,14 @@ static __le16 e100_eeprom_read(struct nic *nic, u16 *addr_len, u16 addr)
>  		 * complete address.  Use this to adjust addr_len. */
>  		ctrl = ioread8(&nic->csr->eeprom_ctrl_lo);
>  		if (!(ctrl & eedo) && i > 16) {
> -			*addr_len -= (i - 16);
> +			u16 len = i - 16;
> +
> +			if (len > *addr_len) {
> +				*addr_len = 0;
> +				break;
> +			}
> +
> +			*addr_len -= len;
>  			i = 17;
>  		}
>  
> @@ -761,14 +768,33 @@ static __le16 e100_eeprom_read(struct nic *nic, u16 *addr_len, u16 addr)
>  /* Load entire EEPROM image into driver cache and validate checksum */
>  static int e100_eeprom_load(struct nic *nic)
>  {
> -	u16 addr, addr_len = 8, checksum = 0;
> +	u16 addr, addr_len = 8, eeprom_addr_len, checksum = 0;
>  
>  	/* Try reading with an 8-bit addr len to discover actual addr len */
>  	e100_eeprom_read(nic, &addr_len, 0);
> -	nic->eeprom_wc = 1 << addr_len;
> +
> +	if (addr_len != 6 && addr_len != 8) {
> +		netif_err(nic, probe, nic->netdev,
> +			  "Invalid EEPROM address length %u\n", addr_len);
> +		return -EIO;
> +	}
> +
> +	eeprom_addr_len = addr_len;
> +	nic->eeprom_wc = (u16)BIT(addr_len);
>  
>  	for (addr = 0; addr < nic->eeprom_wc; addr++) {
> -		nic->eeprom[addr] = e100_eeprom_read(nic, &addr_len, addr);
> +		__le16 data;
> +
> +		data = e100_eeprom_read(nic, &addr_len, addr);
> +
> +		if (addr_len != eeprom_addr_len) {
> +			netif_err(nic, probe, nic->netdev,
> +				  "Invalid EEPROM address length %u (expected %u)\n",
> +				  addr_len, eeprom_addr_len);
> +			return -EIO;
> +		}
> +
> +		nic->eeprom[addr] = data;
>  		if (addr < nic->eeprom_wc - 1)
>  			checksum += le16_to_cpu(nic->eeprom[addr]);
>  	}
> @@ -791,7 +817,15 @@ static int e100_eeprom_save(struct nic *nic, u16 start, u16 count)
>  
>  	/* Try reading with an 8-bit addr len to discover actual addr len */
>  	e100_eeprom_read(nic, &addr_len, 0);
> -	nic->eeprom_wc = 1 << addr_len;
> +
> +	if (addr_len != 6 && addr_len != 8) {
> +		netif_err(nic, hw, nic->netdev,
> +			  "Invalid EEPROM address length %u\n",
> +			  addr_len);
> +		return -EIO;
> +	}
> +
> +	nic->eeprom_wc = (u16)BIT(addr_len);
>  
>  	if (start + count >= nic->eeprom_wc)
>  		return -EINVAL;
