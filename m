Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426608;
	b=vyCIpyjZu5AjhGKviGtWwA/0WNUqqDqQ+p4GqjBMiWUKYryUnoeoOb1Tu+RqWoJrzxpK
	 SQKqMr0LDUx3H128sF1YyPM4nxUzAUHP5YpEufbWP5sOwbPitLpCYz0PLyPmiy2/1A6d2
	 2w+Cl4/Q3xgd8EqOWEql97+MLOtgy18kpgmFxdRWcuXq+O8UxW+/SecAkV/Cy1A1xvhfd
	 SKrW08kwWuc4fzZq0r/tsZEXr8blCfDfIJzqqPWijLowOwpbQVjq7SGujFK/4b/fw7wQr
	 LTHFBD+LLo4oPJTcWfdRbDClQZwykJcoDoZYVHxB63vIknnHkS5D07iBb0SEkp0YSSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TA8W5+90+mOHuNIXRRpwn8U9ux88+LqhC7il7YH5iIQ=;
	b=atgLt/Kec4z4vN3JvBVdxBgndtpwodV6WcSMvlMMlV3Ra/Lb/79CCVtAudff9u+FMUdh
	 WPWoCpqcqYeLZ8lPgww8n+AAB69/ijs0iWMzKIXCU3C27aQ7oBX5qpkKVqnVj5BWC8ZFA
	 FeGn4NjMgNEe1HoNjbDQzO4FWm7N81HkQ1I6Vd2kIl6RfSAo/kIJZcn20YGnD3aaXEh9j
	 29ew9ZLPZpkk08voG3j99v1O670gVsUAh+bd3PkkuOrWvZkbTF+NCo9m7Q8B8jZ2ZkMtY
	 I74tL8HYYM0PWggvC2slhZtr3Uw4lT2TTNPwYKEzPnV9WoMMN7RjH82ie7UXY0m4otQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mvista.com;
	spf=pass smtp.mailfrom=mvista.com;
	dkim=pass header.d=mvista.com header.i=@mvista.com header.a=rsa-sha256 header.s=google header.b=McSvAER+;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FD6606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69FD6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mvista.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mvista.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mvista.com header.i=@mvista.com header.a=rsa-sha256 header.s=google header.b=McSvAER+
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-864b9111becso1132926a34.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1797426607; x=1798031407; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TA8W5+90+mOHuNIXRRpwn8U9ux88+LqhC7il7YH5iIQ=;
        b=McSvAER+thEI4CdrZXTyare69asl1eCCFvpAySBRqPhhTqy8owFMEfp1B5urWCiLcR
         ZvVhYmfdLYqK25ZXaN4Dxy246ZLcR/jy5AVs/+4A1bprZdqEdUItAz6TFkLPU8U/xXQL
         YuSTqwB1fFGal51qUd0N2TahAknDhfY1gfmwA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426607; x=1798031407;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TA8W5+90+mOHuNIXRRpwn8U9ux88+LqhC7il7YH5iIQ=;
        b=XXGzoe4X7CvG8BmEA7+iRbkQ8//0qAa1/k5uBcTyHDimPeD4B1yxYTwp8ZuK2jVUE2
         OjgfsYIXjUYYR8zJsehfRj+pw4SLDfiehRTmAhQDPK4iqfOgfNQGRurCCsD3b+58v8n8
         GI+1EiU0aaN3x8W2Z1KyBBZN4QXFDDTmra+NWny3Xuyt96b6q/56NfHhrNuhK2/jGk93
         EMPtp4VLhu8Q6N3EIZPKjLlsu63myWV9OE9bmK4/eFacZFWNkkQwM9NfLbPjvCxTkawC
         Y5XxxLHdUaYjlUhGllhqjSt3tFtsculuDrEIV6C/yzOw4tdzm+MqaAB4T5AjjOh5Xcko
         zSXQ==
X-Forwarded-Encrypted: i=1; AL+hErHAo8/N5SpBrgJDZ5XXihwMBPXa0xqJTK8/LpgfitqcZnMn0R5Cq0bWJO8HmhuizYUkN3IqyJh6lyVq8Lc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHx1jVJeUWXak0TISfjF8Djwq/EMAy4XfoTZWWLnzq1BYaGiRuS
	D6Hh6CCU4XGMTAA17Xg9M9EHZH7CBBtBhBpSTgvHX50KMN47zZ3iGx8IEk/zKmfmkpY=
X-Gm-Gg: AZFdTZeYNe8Qbxv+TENIi65rkGsINnZWfxSdT2VtJLjTlPA9EMuyfcZeva++f2T+3/+
	QU5mUDbo5BZz6KmqyXjMt6bsVUgIR33vCkNnT8wa6jxPv7FpF/0MvVrBtZuEP8hWbh9kIOIZym2
	lwHMpd8PKrPZ8HGvokzbbvW0dUo8+900c88B0t8snRPJB5IYCUi7kr5xiN4yUDTKsuwVHkwpYDU
	3Q2I9lm+MsJ2BwP5udTXKuWf3P3dGf3yw3S5eDo25opst/ZW7xS17kD6Vtk8mpLWwvPOt9xLrsr
	NcqpQHhCyXQlyKn8gOqcbzY9ilya9e/40gUwEcoXECeId2pQFhj6b0JulUhQX5OnW0O2ohA7/5p
	YD7k3Svz8J2GCmNagtoWmEzci3qlh4HDF26aAKvrutEaUT0hNA6eyDIJgJcdc0J0Ksws2AWKjTP
	bpHLC7RKWLjfyVaNbtWBJD9y+QgW+zX8slnzpjCwHsLX/nIhbJkBGSPmhDOwUAmitmP5zK2BWla
	t3FN8N+raoH76r5HBZrs+0rOPpBV3JXxed94KlfbbQqcmV4vN+eKKYS/fAgE99tidgGDmlwuSiu
	S5QfX79UlC09uST/TeYMn9kNu5axoE7RhV8yDf6tr+7SfcmsnPNxa0/HzkLIvhjAu8a4fg7MWfS
	b3WWXeR578ozg
X-Received: by 2002:a4a:e148:0:b0:71b:7fa1:c960 with SMTP id 006d021491bc7-71f57c20245mr1883829eaf.3.1797426606882;
        Wed, 16 Dec 2026 05:10:06 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:2f32:e466:d3ef:5b82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa27184csm4800034eaf.5.2026.12.16.05.10.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:10:04 -0800 (PST)
Date: Wed, 16 Dec 2026 07:09:59 -0600
From: Corey Minyard <cminyard@mvista.com>
To: Changwei Zou <changwei.zou@canonical.com>
Cc: alexandre.belloni@bootlin.com, linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org, nmydeen@mvista.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] rtc: m41t80: Write the time after kickstarting the
 oscillator
Message-ID: <ayKNp9Kv0A3ew8Of@mail.minyard.net>
Reply-To: cminyard@mvista.com
References: <20261216064220.1777049-1-changwei.zou@canonical.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/x-pkcs7-signature";
	micalg=sha-256; boundary="++5Gz0jcczuzt11Q"
Content-Disposition: inline
In-Reply-To: <20261216064220.1777049-1-changwei.zou@canonical.com>


--++5Gz0jcczuzt11Q
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 05:42:20PM +1100, Changwei Zou wrote:
> When the OF (oscillator failure) flag is set, setting the time on an
> M41T8x gives a wrong result on some chips. To reproduce, on an M41T83
> with no backup battery (here rtc1), remove power long enough for the
> oscillator to stop, then boot. At boot, the driver reports
> "Oscillator failure", which means OF is set. Then set the time, check
> that the driver took the OF path, and read the time back:
>=20
>   $ hwclock --set --date '2026-12-14 12:00:30' -f /dev/rtc1
>   $ dmesg | grep -o 'OF bit.*'
>   OF bit is still set, kickstarting clock.
>   $ hwclock -r -f /dev/rtc1
>   2026-12-14 12:00:18.237742+00:00
>=20
> Why 12:00:18:
>=20
> On the M41T8x, the seconds register (0x01) holds two things:
>=20
>   - bit 7:    ST (Stop). 1 stops the oscillator, 0 lets it run.
>   - bits 0-6: the seconds, in BCD: each hex digit is one decimal
>               digit, e.g. 0x30 =3D 30 seconds, 0x14 =3D 14 seconds.
>=20
> Because they share one register, every write that changes ST also
> writes the seconds.
>=20
> When OF is set, m41t80_rtc_set_time() does:
>=20
>   time +=3D 4;                   /* add 4 s to the given time     */
>   write time registers;        /* RTC =3D given time + 4 s        */
>   write(SEC, 0x80);            /* ST=3D1, oscillator stopped      */
>   write(SEC, flags & ~0x80);   /* ST=3D0, seconds =3D flags         */
>   msleep(4000);                /* let the oscillator settle     */
>   write(FLAGS, flags & ~OF);   /* clear OF                      */
>=20
> The write that clears ST uses flags, the value of the Flags register
> (0x0f), not the seconds. With no backup battery, the Flags register
> holds OF (0x04) and BL (battery low, 0x10). Reading it after boot,
> before the time is set, confirms this:
>=20
>   $ i2cget -f -y 2 0x68 0x0f
>   0x14
>=20
> So the seconds register gets 0x14, which in BCD is 14 seconds, and
> the seconds that were just written are lost. By the time the RTC is
> read back, 12:00:14 has become 12:00:18.
>=20
> However, there is no guarantee that the oscillator is running until
> OF has been cleared, and how it behaves before then can differ between
> chips and situations.
>=20
> Fix this by writing the time registers only after the oscillator has
> been restarted and OF has been cleared. The ST writes then no longer
> affect the seconds, because the time registers are written after
> them, and the 4 s added to the time accounts for the 4 s sleep before
> the time is written.
>=20
> Fixes: 1a7ed2fffbe3 ("rtc: m41t80: kickstart ocillator upon failure")
> Cc: stable@vger.kernel.org
> Suggested-by: Corey Minyard <cminyard@mvista.com>
> Signed-off-by: Changwei Zou <changwei.zou@canonical.com>

This looks correct.

Reviewed-by: Corey Minyard <cminyard@mvista.com>

> ---
> Changes in v2:
> - Write the time after the oscillator has been restarted and OF has
>   been cleared, instead of before (suggested by Corey Minyard). The
>   rest of the code is unchanged, apart from dropping a redundant
>   return.
> - Reword the subject and description.
>=20
> Link to v1:
> https://lore.kernel.org/all/20261215123342.120479-1-changwei.zou@canonica=
l.com/
>=20
>  drivers/rtc/rtc-m41t80.c | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
>=20
> diff --git a/drivers/rtc/rtc-m41t80.c b/drivers/rtc/rtc-m41t80.c
> index cfab27aaa518..ba023fdfb0d6 100644
> --- a/drivers/rtc/rtc-m41t80.c
> +++ b/drivers/rtc/rtc-m41t80.c
> @@ -259,12 +259,6 @@ static int m41t80_rtc_set_time(struct device *dev, s=
truct rtc_time *in_tm)
>  		buf[M41T80_REG_WDAY] |=3D (val & 0xf0);
>  	}
> =20
> -	err =3D i2c_smbus_write_i2c_block_data(client, M41T80_REG_SSEC,
> -					     sizeof(buf), buf);
> -	if (err < 0) {
> -		dev_dbg(&client->dev, "Unable to write to date registers\n");
> -		return err;
> -	}
>  	if (flags & M41T80_FLAGS_OF) {
>  		/* OF cannot be immediately reset: oscillator has to be restarted. */
>  		dev_warn(&client->dev, "OF bit is still set, kickstarting clock.\n");
> @@ -295,6 +289,11 @@ static int m41t80_rtc_set_time(struct device *dev, s=
truct rtc_time *in_tm)
>  		}
>  	}
> =20
> +	err =3D i2c_smbus_write_i2c_block_data(client, M41T80_REG_SSEC,
> +					     sizeof(buf), buf);
> +	if (err < 0)
> +		dev_dbg(&client->dev, "Unable to write to date registers\n");
> +
>  	return err;
>  }
> =20
> --=20
> 2.53.0
>=20

--++5Gz0jcczuzt11Q
Content-Type: application/x-pkcs7-signature
Content-Disposition: attachment; filename="smime.p7s"
Content-Transfer-Encoding: base64

MIINIQYJKoZIhvcNAQcCoIINEjCCDQ4CAQExDzANBglghkgBZQMEAgEFADALBgkqhkiG9w0B
BwGgggpVMIIFXzCCBEegAwIBAgIQD/rh8xorQzw9muFtZDtYizANBgkqhkiG9w0BAQsFADBl
MQswCQYDVQQGEwJVUzEVMBMGA1UEChMMRGlnaUNlcnQgSW5jMRkwFwYDVQQLExB3d3cuZGln
aWNlcnQuY29tMSQwIgYDVQQDExtEaWdpQ2VydCBBc3N1cmVkIElEIFJvb3QgRzIwHhcNMTkw
OTIzMTIyNTMyWhcNMzQwOTIzMTIyNTMyWjBqMQswCQYDVQQGEwJVUzEVMBMGA1UEChMMRGln
aUNlcnQgSW5jMRkwFwYDVQQLExB3d3cuZGlnaWNlcnQuY29tMSkwJwYDVQQDEyBEaWdpQ2Vy
dCBBc3N1cmVkIElEIENsaWVudCBDQSBHMjCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoC
ggEBAOqxRa06rLwKBvrDb/qQ8RtXfeKA9o0A42oZbLF4GYr4Xdt9JE8r3PJRIOUZD1U3mEln
4S/aZoS54Q+5Ecs3q2GGT/Z82VeAPLeGvJoT0LS5t/zXeUcbMuDFWgyj33kiesnuusnOWvpI
SoxN+oBH4oo0+oUiHI65mMjMAlb93x6sabh9kKvHQvHC4x2u7wYv5+NXjnbOhJS/1NjGq+ug
LMXeldFMz0O5qFIDpn3aQGU0htyJQ2SZyxEqlUrgunsrYj9wgfW7XuhAi2j0y5d9oMT0SuVe
KFFnQhTEk5B3fq+OBOW0AU2JdW1r929UtRbAr8RpLt05WI2G2RNVVlHYaU0CAwEAAaOCAgQw
ggIAMB0GA1UdDgQWBBSlYiBQ3LtbV5etI4814lRsqX75TjAfBgNVHSMEGDAWgBTOw0q5mVXy
uNtgv6l+vVa1lzan1jAOBgNVHQ8BAf8EBAMCAYYwTAYDVR0lBEUwQwYIKwYBBQUHAwIGCCsG
AQUFBwMEBgorBgEEAYI3CgMEBgorBgEEAYI3FAICBgorBgEEAYI3CgMMBgkqhkiG9y8BAQUw
EgYDVR0TAQH/BAgwBgEB/wIBADA0BggrBgEFBQcBAQQoMCYwJAYIKwYBBQUHMAGGGGh0dHA6
Ly9vY3NwLmRpZ2ljZXJ0LmNvbTBFBgNVHR8EPjA8MDqgOKA2hjRodHRwOi8vY3JsMy5kaWdp
Y2VydC5jb20vRGlnaUNlcnRBc3N1cmVkSURSb290RzIuY3JsMIHOBgNVHSAEgcYwgcMwgcAG
BFUdIAAwgbcwKAYIKwYBBQUHAgEWHGh0dHBzOi8vd3d3LmRpZ2ljZXJ0LmNvbS9DUFMwgYoG
CCsGAQUFBwICMH4MfEFueSB1c2Ugb2YgdGhpcyBDZXJ0aWZpY2F0ZSBjb25zdGl0dXRlcyBh
Y2NlcHRhbmNlIG9mIHRoZSBSZWx5aW5nIFBhcnR5IEFncmVlbWVudCBsb2NhdGVkIGF0IGh0
dHBzOi8vd3d3LmRpZ2ljZXJ0LmNvbS9ycGEtdWEwDQYJKoZIhvcNAQELBQADggEBAHZrbCQC
o3MAIqR0kekGYrC70EAGRDRq11COufNEXhcpv3YH6BMhUoVinPPNgfo5HPrZAFrLK/KPXYdJ
dgkASGsINabAfY2ljUaJwKlpIewwjS6KuGEn59MgidaAUPh6lbetIoRsLhCqCzAnX1aL99fj
CMf4NMWLUC8TqotnnrKNuw4JSjx4fcQs+U5T1bbgnyDx+8ybONuIEDvinHdKDu2VjoECzez2
y/1IVTPlh57zBfjHJQFqLWzHdou8M+ucdJtr2swXII6s3nkq4pfEn7KnbzMS9quFSuyOGILc
g/3qVwaHNLM5R+8nB5gPI5+u5Uh56w1i+9Ds1pjYAiTHdeUwggTuMIID1qADAgECAhAImztE
U4o9odkEsuVgiJc8MA0GCSqGSIb3DQEBCwUAMGoxCzAJBgNVBAYTAlVTMRUwEwYDVQQKEwxE
aWdpQ2VydCBJbmMxGTAXBgNVBAsTEHd3dy5kaWdpY2VydC5jb20xKTAnBgNVBAMTIERpZ2lD
ZXJ0IEFzc3VyZWQgSUQgQ2xpZW50IENBIEcyMB4XDTI0MDUwMzAwMDAwMFoXDTI2MDUwNjIz
NTk1OVowQjEcMBoGA1UEAwwTY21pbnlhcmRAbXZpc3RhLmNvbTEiMCAGCSqGSIb3DQEJARYT
Y21pbnlhcmRAbXZpc3RhLmNvbTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBAJm1
ZE9brEiQnF7EKiV+aYzHyqPFJ+z1wwdJ4wvNiwUCgXJejBxFj04Z7A62Yx6Sp59vfjbo05eA
IOyaLOFp3vbMBQAe8Qe4XrFv7wPcKZxwS+sgCuBvNs4NVGKYGjiKZW8WPq9ZcEl5BM8BLMrl
rchAUHJJcMdcEJUsed6rIB//EtnGOe74/vR1Tz3sN1WzC1Wa9COvcbLgVvWC/o4WysUfC9+f
9/5JzAiib7U7S/iRigkmEahibZgYKB7y6F1v9hxUwHxfa7GtJ8cv6LtRcPLhAO86GgXMfpgq
k3fxzQu8uwACpINbmQNLcRzg6mHFDYRK3mFp4puUnHO5EUJ8RgUCAwEAAaOCAbYwggGyMB8G
A1UdIwQYMBaAFKViIFDcu1tXl60jjzXiVGypfvlOMB0GA1UdDgQWBBQiHrUOKuj1vJe3OXAz
gOP5Qbl2FTAeBgNVHREEFzAVgRNjbWlueWFyZEBtdmlzdGEuY29tMBQGA1UdIAQNMAswCQYH
Z4EMAQUBATAOBgNVHQ8BAf8EBAMCBaAwHQYDVR0lBBYwFAYIKwYBBQUHAwIGCCsGAQUFBwME
MIGLBgNVHR8EgYMwgYAwPqA8oDqGOGh0dHA6Ly9jcmwzLmRpZ2ljZXJ0LmNvbS9EaWdpQ2Vy
dEFzc3VyZWRJRENsaWVudENBRzIuY3JsMD6gPKA6hjhodHRwOi8vY3JsNC5kaWdpY2VydC5j
b20vRGlnaUNlcnRBc3N1cmVkSURDbGllbnRDQUcyLmNybDB9BggrBgEFBQcBAQRxMG8wJAYI
KwYBBQUHMAGGGGh0dHA6Ly9vY3NwLmRpZ2ljZXJ0LmNvbTBHBggrBgEFBQcwAoY7aHR0cDov
L2NhY2VydHMuZGlnaWNlcnQuY29tL0RpZ2lDZXJ0QXNzdXJlZElEQ2xpZW50Q0FHMi5jcnQw
DQYJKoZIhvcNAQELBQADggEBADkBdRyx41eUGmsYXBXt3WCsYeDr26rJL7lbx2PvqaZyRCJm
J9CN2TljF0YHsXSPU+un1RfUlYz+PtcNFIqNuSf3N5fGU0bEpSzXozd/nZ32yWFLkd5CzYyN
F1xrpbyP2a87jKM0uqEHXZFl7NPiAfEchjFCddciHTOXjN66L+kJ/ZsOoNJLG8yFN401EGew
Nk8z/hJjWqR7DG0/YWn9h7jQ5SmqkqyhLwTO9s6KoByacWuKpKWSc/DaOuWmROlROrOA1hD8
0sKqC6jGeLxNpiYzSwBy8qKF0weZdhcHUeO1HOm1csrvWl1UghnlR7SLir3bb5LiesTVvSuR
Q3aDywAxggKQMIICjAIBATB+MGoxCzAJBgNVBAYTAlVTMRUwEwYDVQQKEwxEaWdpQ2VydCBJ
bmMxGTAXBgNVBAsTEHd3dy5kaWdpY2VydC5jb20xKTAnBgNVBAMTIERpZ2lDZXJ0IEFzc3Vy
ZWQgSUQgQ2xpZW50IENBIEcyAhAImztEU4o9odkEsuVgiJc8MA0GCWCGSAFlAwQCAQUAoIHk
MBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZIhvcNAQkFMQ8XDTI2MTIxNjEzMDk1
OVowLwYJKoZIhvcNAQkEMSIEICxC51o6qe1YN8lvmKgxfd6RSB51xTkst6yZTuKIMoQMMHkG
CSqGSIb3DQEJDzFsMGowCwYJYIZIAWUDBAEqMAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIw
CgYIKoZIhvcNAwcwDgYIKoZIhvcNAwICAgCAMA0GCCqGSIb3DQMCAgFAMAcGBSsOAwIHMA0G
CCqGSIb3DQMCAgEoMA0GCSqGSIb3DQEBAQUABIIBAIcVM5DiWhQb8mMpnaTXUOl8Za7552z8
eLXypOlWhswcsakplSwQFQUgM4Efv98nxOfdhCJb3AcwQ1+nl0SDeTMZE6yCZHhAWTetpiQd
BeoxgMPBwY+Wr0fSGUuZkhlayI5HfH6WlXn5CeBAq2hTrSAL/UwVFqr+2w4wxhgVPkcVDFnI
iP2X5JuWcCxttZN/SGTmM3IDiX2KdD96Uu2BWrP4fG0Jqlf5/HeWw3ETROQxc/dT8v2p0K23
hbeqsn0TnUvB2huW2+wi5rbXINzBoSOoT07qjXt1m6/++tcxKlE/VcgKGsx4iV+nS8tkuqle
DAD4D/bPkbbZ6Mo8vz3PbyQ=

--++5Gz0jcczuzt11Q--
