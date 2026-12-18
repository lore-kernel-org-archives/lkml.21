Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561212;
	b=OvdqgR5sMjib+JzTzYtTewtVnm+B2O556s1AySYeXzwL7JA4yh0bhfOv1AxiBWCQbSuD
	 57Sojm6seuE08gXA4nJ1X/HVmhYkaktMVcvq6dQuuDTkw66eB+deIbZMSXuqVVpF6kKFN
	 UeXDjlv+CgMWJIMdGShZvCXHQf2noZMx0aL+pcJJnXTN9tONiPpvLUEDY6TJTx6iaS6qv
	 fLuYKDm2SalRkrX0H4CNSWzyxplshTv1X5akJi0Z5fsVVC4Z36HYND/VobYYDVBZCUaJr
	 vfBxUAMz4DoJHH59UgbCLtKWNHNhA4TUcNQ0jpjXI5XCENXOhXxTWEqC3JNNcSzO5BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561212;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=xglUEaITw6zYvQzGHNz2dbkEoP8DT1TNdMg8moBGEhs=;
	b=WS4jEki05ZF8hFZoUVZ5+fwTKniUS43tHusLkl731IZugHo8715ulrH8YuvInqkCefcU
	 zt5INd8212dCQsYcAGqOYw+j+IjvPZgLCSCQBLSXUibmJtfX06oWtLplDWH8WZBxwJ+AL
	 ikwaH8edL786uTF2Mt1vV9LVy2q3rjJqYUVqERQyzeLRYRFFpAYf2UyLoaopH5J6Y6vqa
	 qt2izE8hiBcmTg0S0wJgo85zLfFRrFh+1ViYJQCryk19HYdeDx4g9evi2fHSoO+J1jhOx
	 IBrUf5Vt47Pj/DtaoIR4ueqF1guE8oO/TqWaZhhPJNjSrgJbzow7s7TrCmxCJdUow7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=permerror header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=ZsG3LnPV;
	arc=none smtp.remote-ip=115.124.28.217
Received: from out28-217.mail.aliyun.com (out28-217.mail.aliyun.com [115.124.28.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D80606A32D;
	Fri, 18 Dec 2026 02:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7D80606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=permerror header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=ZsG3LnPV
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797561204; h=;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=ZsG3LnPVraTT+7yM3xQ5XmzINbPjUkB4wF17+5863MlrZFvg5zKOao1S8enDSldYTi2SU6Nlql66hfW9T6bWnysd2XYbT5c+ycyIoaE6Mx2Ii+FUPkYbdGZncILWDPwpafagYEgMQqavYqAiPIKU1jcJglNXZWgY4D4Nyd8/M44=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08117847|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00249692-0.00016871-0.997334;FP=15485312242621165098|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034254;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kQZBIiM_1797561203;
Received: from 127.0.0.1(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kQZBIiM_1797561203 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 10:33:24 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: netdev-bot+sinfo@kernel.org
Cc: Lino Sanfilippo <LinoSanfilippo@gmx.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: slicoss: make the firmware size checks match
 what the loader reads
Date: Fri, 18 Dec 2026 10:33:23 +0800
Message-ID: <179756120334.231150.11971516985659583035@xiaopeng.com>
In-Reply-To: <179756093569.3303.2232478466754215349@kernel.org>
References: <20261218022405.136461-1-guozh23@xiaopeng.com>
 <179756093569.3303.2232478466754215349@kernel.org>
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

Hi,

Thanks for the reminder.  The two missing pieces of information:

 - How it was discovered: an internal static analysis scan of the
   kernel tree flagged that the firmware size checks do not account
   for all bytes the loaders read, which was then confirmed by manual
   review against torvalds master (db76e4b3b62c): the sequencer loader
   reads 4 + 5 * codelen bytes after checking codelen + 4, and the main
   loader reads datalen + 4 * numsects bytes after checking datalen
   (with a 32 bit datalen that section sizes can wrap).

 - Hardware: the change has not been tested on real hardware; no
   slicoss adapter was available.  The loader logic was reproduced in
   userspace with AddressSanitizer: a 64-byte sequencer image with
   codelen = 60 (the loader reads 304 bytes) and a 68-byte main image
   with one 56-byte section (the loader reads 72) are reported as
   heap-buffer-overflow READ of size 4, 0 bytes to the right of the
   64-byte region.  With the corrected checks both images are rejected.

Thanks,
Guo Zihao

