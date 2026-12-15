Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338178;
	b=V9GkV63AbpedXds4RL4ZNvBYqIbLLlpKFA9/6v2NQRJhAjvXmbd/7cKb45dGhn5wSTUh
	 FeVIo0Q4BBuEKjttMAuaZJpa9FvkvFSDz2+II6IpuVBEtnJOVW0eJYnRG6WocMXl+zOKI
	 +0Qo3vS6hgHqmE/t+7/StM7zGC69REnjIRqc1bUM+aF5wZrvU6MU7rzTIUNg6Q0xFjoXS
	 NTGXHlnhEtGLFEEqMPxj9cvQyO5i8VmwCHOfw7g88WVDBs0GbFolfA5gTV/eB4mngUVsm
	 6ql/Rm0lchny9JWnf46skIaMuIoO73ZmxYQEPrSo3jWWsTM9y+gjmvcUSpJx2QYWizw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9rLrRDjsWhXM30qk7QrEv6sbEzTQXa8bWrloTWPleKU=;
	b=F0pHp/ovk94NhBwK3sHcisp1NanHapYa3dxWDZ5FBFAshqSILdOZ9a9n2Y620QfoZU95
	 0ovxRsiU5Luc6MvRIT2OGcvMFBITobyXy6voKuH79mIggb+DnskyjPtfmQqdhQygzaLng
	 hCJ32B2xlYTUowFGpAnSsrT79tiL680+966UGkKZz54PUn6ttRTMvQWire5fFd4YGZc6z
	 zCojm47qNuMf1ibCe3MyQIxZLIuLdvOMxdCcLVNqGZ+9vhGVfkwan8QI0lJZIKSK1Sa9d
	 h8KlmiJF5wVghUlSeTqsuGdW7jyLVRYBQENvNF2HLJ52wSYlxGy2rQ7KEae28qQSFSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pardini.net;
	spf=pass smtp.mailfrom=pardini.net;
	dkim=pass header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=K+ceuBLP;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F62E606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F62E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pardini.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pardini.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=K+ceuBLP
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55ae474103so102119466b.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1797338176; x=1797942976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9rLrRDjsWhXM30qk7QrEv6sbEzTQXa8bWrloTWPleKU=;
        b=K+ceuBLPhVUZ6CImK6EjaUscZKrbNvgtrFc/KHJrPK2mCiBhLlX5mqPp1oXCI7vVWy
         8UqVFPvUE44ZgXzDVJpmsdKiHs6i/N5KCQLsvDicIbGQlmrCbNxieLzW/IMyoU7QX17t
         JB/Hc34TPUaEzC5oJuaDFcsgDne3EmsNfekKIfbrNXqiKHhSLgQblX2TGjemkoqHmrG0
         tzT2V0npirF9G7z56XTD+p8RnfTgJt/FSc1BSkGdneslBjd+9LREUpCUhpv/c563i3rI
         no+AdSs+ahQU7F2h7Uw9PHoG/0V4OJ871BB38wefMW9UO8HkV24dnOs5XTCwJD0XoSVL
         GpPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338176; x=1797942976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9rLrRDjsWhXM30qk7QrEv6sbEzTQXa8bWrloTWPleKU=;
        b=IR3Y3wilTvXMo5n1WBWJun269q/df3jxT9pwucIYudI+n4TQXAX0b/4mLP5VcKIHcT
         dxShiORMAoEts1pZ7aIjD58enlTFdmKImtjzikSwGeA0epddqjzPd36DxLRvVTub7Lj5
         isYd5q+8yW3BjpMafQDPsh4+DSkDufZW8/RGEe0l7V+ZflH5YP6nyDGTIRypzOE6wvvZ
         VFiwBwB5dAQ4zqEkFJNCw4BGoJ10dODrsTPgS6BsswGRcJ4dvJSycBIXpc9NbW6PBMnu
         MmIVE9HgVWAYVbwklTaWEcnvcLMR1Jv5p3hEWiKyXrawbCgK8gPmAf/ShvXidfgsSriY
         iHqQ==
X-Forwarded-Encrypted: i=1; AL+hErEcWig7Hyf0Hmdr4fc/ojx3b2INdUbiD2jT7ou9/NbZqrPlnnJ4d/YLtETO3S6JsaD0jHs1fyq+Tku6wKk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lBjQ7VQ+O3bcugDUa9vxNQzIXFo6voD6faXHQHcf4gixEeHBp
	/h+XuVZIZfWVhr4EHlvpkwqB+LmSWvyc/wfo1YD0/uNPMxK68iEnksjwCTSoipWfFA==
X-Gm-Gg: AZFdTZcMVPaWb76M4mBMxwcsqQTzDhKhxdiX9OtKBi00gEIgb9eA0kQyCSC0p43nLf8
	F5Qe71624sNTWW29x1HKVXuB7Pw5PCoPERNxZLIUDCX+/hxsTT8rtUEqZOPQUbajp8YVJZskeAo
	Fjbu+pyDP4LDurCf23aeh2OHIaY4Cz3bXPOhfmyx8yk3oOdWlee0Zigv0Oio22C217+fAukSMpz
	jZrv2n4ek0Bo8FbIJKiQKqtdSdCfX2kd/Jqq9xXgX0QKuN/Cu877OMv676lsQDjOaRQgmT4ymu1
	Vg2a8+IFCr+yInAGUKOwSWSCwkGl1VCxhA7XSEDD4d3L1VfS4EvgtvDBb+e3FwMhN5sy2RakSrU
	3aVtpo7BPDdTiaDC26RKgELQZQUS/NsaJ4pNWzdxGT0ElisKCZNc02Q6F0om9bHjm8e7aygz/qn
	ZORsN0T14zzv4UC1VnCXSNnDzVD0CyXfdGjx9hqjDxTyf7WXx0d/Qwchmz86FLFa8a76yPzGl2C
	Z3OwYXXwPw4szG8oj4nASPTDrNA0NUhHH+o46MFac44e6gZ4JraaXWTatyMfXZqHp84nxG4hOcZ
	zn2mmFz6/IPOAi6TpEnZ8Axt1XdPEmZwn8dg30KclcOE6zL7iJ5AVu5/ZwW8DmkaUuuxnA11NPa
	QR2GkP+PVYWeKrcV/UfhWZDB5Wmbkc0HKPysHpwkoqbSTQUokWPWY0ND4/dN5MYFFcd6Lkf2hjr
	GuHmwGalcMDqnzp77yn07xWQ==
X-Received: by 2002:a17:907:6091:b0:c55:7351:eedb with SMTP id a640c23a62f3a-c55f384cf92mr689233966b.22.1797338176307;
        Tue, 15 Dec 2026 04:36:16 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:708b:b0b8:18f7:2be9? (2a02-a466-4d7a-0-708b-b0b8-18f7-2be9.fixed6.kpn.net. [2a02:a466:4d7a:0:708b:b0b8:18f7:2be9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee46sm54009466b.44.2026.12.15.04.36.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:36:15 -0800 (PST)
Message-ID: <2fad34e7-5731-434f-aca0-2c7811d9418d@pardini.net>
Date: Tue, 15 Dec 2026 13:36:15 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] arm64: dts: rockchip: add HDMI RX audio on RK3588
To: Igor Paunovic <royalnet026@gmail.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, kernel@collabora.com,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20260721064115.64809-1-royalnet026@gmail.com>
 <20260721064115.64809-4-royalnet026@gmail.com>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <20260721064115.64809-4-royalnet026@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 21/07/2026 08:41, Igor Paunovic wrote:
> Add a shared simple-audio-card routing the receiver I2S DAI to
> i2s7_8ch, the receive-only I2S interface dedicated to HDMI RX, with
> the receiver as bitclock and frame master.

Tested on a Mekotronics R58X-Pro (RK3588), on 7.4-rc6 with this patch
and a board DT that enables &hdmi_receiver_sound and &i2s7_8ch. The
board's HDMI0 output is looped back into its HDMI input (3840x2160@30,
default EDID). A 440 Hz / 1 kHz L/R tone played on HDMI0 comes back
on the "RK3588 HDMI-IN" card with the right frequencies and level, at
48 kHz and 44.1 kHz; 60s at 48 kHz without xruns or dropouts.

Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)

About the cold-start issue from your v3 testing note (EIO until a
video stream has been started once): the driver sets AUDIO_ENABLE but
never resets the audio domain, while the vendor driver writes
AUDIO_SWRESETREQ right after it. Doing the same in
hdmirx_audio_setup() fixes it here: capture works right after boot
and after each replug, without any video stream. I'm sending that as
a separate fix to linux-media eventually.

Heiko: the binding (ee6a964dca65) and the driver (d667a3c4d003) are
in mainline since v7.4-rc1, so 3/4 and 4/4 left behind, do you need
anything else for those? Sorry for pestering, let me know.

Thanks,
Ricardo
