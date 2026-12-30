Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652805;
	b=AUzVc3d0YGl0ayL7CyuqDvRe32VMDvLJ5YKTPBLF5Iimq2M5/7BEaMP3tMnKpEXSIPu9
	 x1kr4kbT/Fmae59WePphTlGewgglpjXz5TmP87zx4bJe2A4qN+vTWClrgi+Lhd1Toq58d
	 3NLY5MwzORyus2tIAIc5wgmk6iHwz0Dus4s6rFqfUl+VIolofsYBNc/wKG3ZfFTXktDU+
	 AB4HuYz7Os252TfMs82/DF0p4/2OdFFFW+e+oi4Mth/1rJlGDlsqL2RHW+oc2TSBcuU7e
	 41jnVzSXswyaej+/5+uPda0u49q2JnfXuCFzLvjOPgy6A3zDLBKQITFyWBEVIT7BIlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WXjwxOsM6UjMYSeaWelvbqUxRzoWDU8xA+KIxQIvxZ8=;
	b=Lt5HFiorOWONmTWgqUSlFj+i072EL/aM1wblgdlvBkI4WDbDobAILleygrAPrkdOvexp
	 sWme19LGGRBqliR/OySnu+v7VXkkaoc+JpJG5KY+mkDFp9jmfuQwxF8mx2Dt683ru8gLE
	 VxGg8r2MZXnPgoVdi7qAVuIRydCMIt86X247zwJ/Oy1q/BoKb7CsHkGad0ly2CrOsRYdw
	 GAH9zdNud6lop7sFPTHvTxZ6cSqMtwAHTyB1BUpkesVN93pJ7GOKVINozJeBfsp1o2kV9
	 QWfKgtNEtd+FHE8flLcG1PTE6QkXt15jFXu3ALqUiL8ChgtG8ZwRNpElDNnriICoUsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=qSWL70PM;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 279ED606A692
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 279ED606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=qSWL70PM
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so43803585e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1798652803; x=1799257603; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WXjwxOsM6UjMYSeaWelvbqUxRzoWDU8xA+KIxQIvxZ8=;
        b=qSWL70PMcvt2+g6C9rvJWtTAPK1KL7KeHawIn7p9VMgFOuKVLV/3x7R0e9o1amgEFL
         r24vInZ6RuIPoBhdcM3LZ9jyc/Hrlc7b0J+DbZOnxqEyclJRct194tOzi0FaEQkkkXwx
         GXamFmyvySc3Yd+AOTHObbJeWr3NeLsrDkPms3rsP2lqfjeJsXHOJzYKwirurYTQDABs
         kG0Rz7CVxJgALo10lgcT4FtFLTmI4PH8Yj95Cj/WWadOQNInd0qiq1dw54biaHbzcPTr
         92t3DEx3mdNPfiObbosScHMdRZafwqdIm7oSGloyu+VFommBxCUA+qHL3cbnxSbTaSAH
         SpHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652803; x=1799257603;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXjwxOsM6UjMYSeaWelvbqUxRzoWDU8xA+KIxQIvxZ8=;
        b=cj+Mh4fqvbJdb0dP/N4R7pNoZEipBD47rNaPUL0DgJ4sMqnrBhFUY26dRVScN6mSBo
         9je00w+7ZyB+cHgcTqPqikZ4XfXpPxrqzDtAvduCA8yghe6jT3csoHpyy6OsQVUu62uy
         ZxP0JlJ573TpaLyTwQ/Om+SdNaaJLr9tY0uZscqi+n9P+KTOTfyrHJOoDN0oSlSK0nU9
         E3fxazUQ4HSDKpCRRV34F921adKq+3RTvhtJkExCSoxGiW9Tyyx8ItX6AbOyGuStgRQR
         9iyd7hIsmt+UkowEQH7hD+kFAjaIVQMCYHzLCG2AzAVesyiX6qD7nHxLwUzNHW4JGOA2
         hYgA==
X-Forwarded-Encrypted: i=1; AL+hErGwsdNu+Mj6W3/wK0j5JjvBWM035JKJfZZE8ZP2igT6T7rojP4ekjeys4wsakPe4R2B1ZTSBrn++t9iUcE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQLEyeVZK/AIR50QWhc8EMA2zzBrll1x+HFfRbSYjH6GkBTJwA
	RMhjatNHDsgO4djNwo85OLI2A6XK0Twl/21GWkEdm2XXJ3A8aM528mU=
X-Gm-Gg: AZFdTZesVltYwpHZHBiJ/F0GWcnIHGsPTgDRIxgrNhMhPxQPVHJ7Z0KObzG9WS1Q/oY
	F5ZyqFOzEGi0FU2r4njc04mQ9rxLQ8ZptA8CIyB+TtwxFgSRDMzq90G/zRR6r/KajJgQP+nfsWS
	vODBQd54YzCp/JYPV7u2wi0eyoFNf5AeJo2AwK8FegRxJjFRDC9kNCdEUnPWpGbKDgMvWQIIQWZ
	8Hffa+R/GBhCMQMJNcXb1f5rwDlxJfexUldD3q10Q4m49IBUzkRQ4e/fTfHPnbHDCWSRK4FsPlW
	+jHOIVOFrorJapauBZKAdl7smTusYY5PPLFKdLbWeNJw5yKh9FYBRwzPkR3oMkDQPB/UU6xqAVY
	RJn6xvApAXt/ji92umyiufwkEG8/4bPn2kro5VFtWmgeDV+IdNCrRLhL055x0L5fJe8cQOjkdv7
	sjRs9ORVliDCJcFWZOLH7b4KHNGvW3pS6c8ZitnaGLf5sXMYTSLPFtaRWi/fmgXgtRNTOm+8oq6
	0QE7RIQfeD+9rQYZ3yYYj0gNc/CcqTN3sR1AwhXv1iBlMnNYji24IfCAgZhs1z++TbTYbgH/OIF
	kXDqdicvtQ1T/y7XDl6T+DF+PehlpS2bL5WbXOcHARkA3kMMMlK859jwkx8BH9OOAkzp/+ee1j2
	DsUEutlVGaados3fFoPL8xR5IB1g=
X-Received: by 2002:a05:600c:524e:b0:4bd:c0f3:c05b with SMTP id 5b1f17b1804b1-4bdcf8c9abemr453584605e9.12.1798652803341;
        Wed, 30 Dec 2026 09:46:43 -0800 (PST)
Received: from [192.168.1.3] (p5b2acdd2.dip0.t-ipconnect.de. [91.42.205.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm793046455e9.1.2026.12.30.09.46.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 09:46:43 -0800 (PST)
Message-ID: <9db68607-0c52-45df-8c3c-1a08ca0c342b@googlemail.com>
Date: Wed, 30 Dec 2026 18:46:42 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: Linux 6.12.124
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-kernel@vger.kernel.org, akpm@linux-foundation.org,
 torvalds@linux-foundation.org, stable@vger.kernel.org
Cc: lwn@lwn.net, jslaby@suse.cz, Salvatore Bonaccorso <carnil@debian.org>
References: <2026123028-amusement-survey-0212@gregkh>
 <2026123052-passably-asleep-5e84@gregkh>
Content-Language: de-DE
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <2026123052-passably-asleep-5e84@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Am 30.12.2026 um 14:32 schrieb Greg Kroah-Hartman:

[...]
> But for those odd users who still rely on the older
> LTS releases for some reason, here's some releases for these issues that
> you are now free to upgrade to in order to feel better (you can just
> ignore the other few hundred unfixed CVEs in those trees for some reason
> just fine allowing yourself to stick to these old kernel trees, so hey,
> whatever makes you sleep better...)
I would hesitate to call Debian Bookworm (kernel 6.1) or Trixie (kernel 6.12) users "odd", especially because I am one 
of them.

I had the impression that the reason why LTS kernels exist is that at least all fixes for very serious CVEs (i.e. those 
with either RCE, or LPE triggerable remotely via typical web/mail hosting software stack) are backported to those 
kernels. If not only by the upstream stable kernel team, you and Sasha, then at least in cooperation with disto kernel 
maintainers for distros known as "rock solid", like Debian and the RHEL familiy (OEL, Rocky, Alma).

If that is NOT the case, please educate me: are there any such serious open CVEs (RCE, LPE) in uptodate stable 6.1, 
(6.6.), 6.12 which are neither fixed in stable nor in distro stable?

Because if that's the case, then there is absolutely no point in having LTS kernels at all, and you should declare them 
EOL immediately, and tell users to update to the newest stable kernel available (now 7.3, next week probably 7.4.1).

I use Debian for web/mail hosting, for some private, non-commercial, yet important websites and mail domains. And the 
daily admin and maintenance for such sites is more than enough work on its own, and for software updates, I want to be 
able to rely on "apt update; apt list --upgradable; apt full-upgrade -y" and still be safe, without having to build my 
own kernels, and distribute them to all hosting VMs, and keeping them uptodate by manually rebuilding them each time. 
That's why I contribute some of my spare time to test all your stable RCs and give feedback when I find something odd: 
to help achieve that running older kernels is still a viable thing and a sensible decision.

Am I wrong?

Wishing you a very happy new year, and best regards from Upper Bavaria!
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
