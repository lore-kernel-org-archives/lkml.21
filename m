Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024825;
	b=ZUcTsRuG5HJWxtGaRCUT3aYiAxSjzJdwvtM3RSHkvy7XSswt6JOL0AHD4QeR4rp/MW6h
	 xMRRcK5NZFqcwMzIdU/2fEayPpcS0Zp7w5vxjPl0uyT4DE2LMGI/raiFCXl7HXxptjqWE
	 Xgfs7vVLkyi8VvfkysK885iJ/mxQqoxxwhfIQ0c0MzgzXUN7tymoCnmvKT8857Mo8LCHN
	 QcRSGiOHYNWaFoTPCgp0+2g0pJYjMcsiVYLeBbl3lLNqnFObBfrdlKmwLb8YVwnNGScHI
	 RsWMmaE1+LaSV91EcRHDI1dWZaAprIMTfTnvmSvliSOvG+tigf6nziiwn/WWKkFF0SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024825;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=jJ67eM2L0c8s2zAsFdWUrES3CYLQbYliJCUWCUYlIoo=;
	b=NQDffkDJMXpe+zWui+qodHyRnrvDbpba93qPpwA/8Ok7HvicYfBmKKEB4R2i3W5O5mCU
	 DlirQXYaA3pxwSZg/O6s/hguDvRyFpEx8Os/WPm+gVL65oeCQcWnXkRrZZiAOPdIp+TU7
	 l6C6Vs9m5F6SFQzbsspurcxwuwGYOtAj0jp/kevm+NVatnO4A0hiRKSKzT6F77hq1vJYN
	 BfO25WRgI+YRLt4k1JM3KbIW0opHekhFOP2giAPBKQyIXxnz2KbiCeRJp2IhhnnKkHmQN
	 swO5rNq8IY+9K4JTruvldGpT2Y9TxRGsi1vamWTvO86TgOsDEyueCt1QOkg/vP/8+4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=LPuhECp6;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06272606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06272606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=LPuhECp6
DKIM2-Signature:  i=1; m=1; t=1797024821;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:h9Gxjl0H3koHZEMIH2/4pU3mFSOP
   EobceWuGBk1QOiwcoPrduTK4VRn3YTCKUBqUUzEnv6J7imSoSXkrJWlI+spvY7zLfwnblta6Oco
   16RMr4MBVWtNWxA4k/M7GdpiW2AoyaewTJZPzONpub2Dmzy19yVtJ+vqzLYCLAB+UmHN8iqbnb0
   v8mXn7Ay2oGzIrl0vS+FuQGij32uNinq1jTFQjeRYvyvh/I2cmEUKLIHEUbfVKHkmiOz7FmqFJ8
   JpKbtVRCLbPAyfFuAy2qiUNsDBImUmLCI7+SPSoEp1g+QeFwIGow5bXo5YCklmgsjz+ocmV2Afx
   NhG5RK0QuSmUKQ==;
Message-Instance:  m=1;
 h=sha256:
   z9WV5sYeQKmEDIVyXL4GF4rfcY3T4aFvLI34v8BmdR8=:
   mUcJrLLSMbGVJKkLHb5ogiNPgZYYinRDsGBxnYK7Xl8=,
  sha512:
   W6PQeOBhdRi2xLNPZzBGzA4AwylYv/wv+k+JDVoypMVQ4lzF47SpQLo71SWc3g/SkxabcPYUCvJtzZFO8832vQ==:
   fpkbpR5Tx9l4n8+EOOwMmhtugaBIHT0BJOoW9eL5pRju7M8hOdQ8GJQviZl/A66oNYLfNKsMfH6EuMtKUE8YWw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797024821; x=1797629621; i=w_armin@gmx.de;
	bh=jJ67eM2L0c8s2zAsFdWUrES3CYLQbYliJCUWCUYlIoo=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=LPuhECp6KPtfQ9g5BImfj/R5Zfsiv5/LZCLhRifvRHGMJzOkFAKIoCSR5AQ2B5Jy
	 3SPTm3jYF5UhqYY6Qq9iLNxOdqy/ddOMdKGC9QjR/lrILg9imZArkf+/Hcy4fliRc
	 G2Cz+q0Hq80/vfLavMLAFzTLClccEBBoZlnwpoFn+3xx0FroDrQavNnFW5bM11IO1
	 k5VnfEazYKGXOKQZoC354/SxMv4TzFicF48QnV8SRRYYV9/OCVmkdbPqD7AQulIIu
	 Dw5QefnB36cstOVIS/vexhBBuo+afNIv6Gq8mhwbMfsOeGWaIPxp05JkhRUxZlmiH
	 drJWJx9MJnFgMx8QiA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MEFvj-1xk4K82tYT-002EHt; Fri, 11
 Dec 2026 22:33:41 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	i@rong.moe
Subject: [PATCH v5 0/1] Support custom sysfs groups on multicolor and flash LEDs
Date: Fri, 11 Dec 2026 22:31:03 +0100
Message-ID: <20261211213336.430872-1-W_Armin@gmx.de>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:RSeT9M6bngfE6Rimg/vc5fsshkrrt3mQ1z/P0jKCpfo0wD7oT22
 OWluJoMqe/jKUw6tHKpYxxzB4NRMsiy7LZ0nkmxD3QlOCYwXzqBfbzldVDmkMJ/jKaejCg6
 7CppFeNIsd+e9MqH4cM3gRjfiol3AFFcssZRT7Z/dqr8Z4zEIijiF2wIbWcIMBP2VYJLJxi
 gMUvYAdJT+MQw38/kIKTA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:0W9bBFRaeb0=;+sPFW2JIrZsGeP1Evi4/jlRLxeM
 TX58UNtEt+wEVxdFqrkEzfgeAPZICtx0ArwH4wIg+NYVwItYnPMK/0Vij0XKNpPyU4vsAkXUf
 FYupqjGII7aQZQJ5hjyOjFkSHx19A0jWoJJ0EZM/wlBdY0kwddiJfP0zqrdI9C3Aq5IeRtLRz
 Cmbl11tj5uRiDbNArueHn+izWu3eyrLFxhPZmYu7Swbt3KIfYl5eVfrgUL0jT51FujkXfpSfH
 Dv4PgoUEYPSyyX9jN2FzdAtF+1K/q19q5/LMYc7gp/OvuJJ04wVoz7/qU8prVMpUjI1100xRq
 kBmbmLEQ+Euyef6rq8XB3pb7Maw+7rHUrHtI/BVBLawR31lCX6hou/8d3Jnp+bZVQGX5cZHuf
 vq+K0sA8d02F+R2nAO+clhlaqMoPJRb9mqXyTXXmw6WRoEQRO2JKh5b/7GR9iM73a/B7bVUDg
 8osHL+0W0RTPpWdVZG3MasUaPVjDVt9qdfDEqpJZmpSWy2Nm0Njn8GdErsqjldRYjSRugxWZg
 kumIguMyR2pBbXrY/bzxGxRMqC8ZT1+ake/fmxih/wRq8kdtgC9aw4Bzfy/zulOuw6/JIW7gv
 sgBXPtCXl2wNpqgGA3zSLlJxxjwPP+tyymSlPr5WxzJEfmPIqM9LwPMxJjDw5K+831w09LyPj
 jh9MUZx74gDPOLftyC6EWx76D26httPrfl/weDrEysQb5+M2x+PBeuHaoT9ZVSsK2CyTYrmAd
 +KjYKy3Fb7W3Rf8smMb9GEiTqiJOBvIREHRhfIq0cCDJeV2pvRZ6QDxf/DLY4lZgRP+ydoilI
 pbVJA01TX1HYv0fzrVgn0s30eKAOQOmRWg+pn83OXzsC22wdJDRN5ZMHl4RyXgT3brJPgDqU8
 4JEofwqzHBrHwTn7W+eluXm8c3FHjr3vdxHapOGAaXHN/NPl6fYfEFBVjKpdczQy93iAI550C
 VgXUGNBZInEs+ijerRz2nu+HlJ09LS8m1WR+C5WbIC3z6NdxJZ9nedBwhaDnhMMQohGe+hU69
 seibU8vKj6MalVi14gWQ6F/Q9wDDKg5gDwwUqj9JBoOEQg25jXH/TEC4356BMhyGorKNwB3Qu
 EwiTokFeBh0hcJCdhA2KbDtzICbe9PKcgsb5S7Xx5ewoevm9bB9bvzUAEsFGc10aaMR2G59Aa
 D9Y6UoA0f5KEFFGwHbD1C7w2I1BrNVvMHAVOMjz0fku8iWQpAH87wLBQKuDnosgKvOKwR1Q9q
 Q/WaejFdoST3B0G939jnDdg+iw9FaNfUKX9nTKxFMUIvmaJc1f8674v+7+qE5yfceGqZ6y9bt
 oLAS5E7UTQy9uMElJFcZwpz5iEJYVTen12YaH8BbDp7xC7RyiJA0Uol75ks69dSm2Uzkd5Npx
 N4FE6qXqKaFlSer3WFE/JUAuAplwwzkSe2Hizp5sciIW2q8obpS+fkAuI+8pcWhbNLLG106Ay
 IRTvlWyMYNMHZffZSIhlUNhZF8meVz1Ux0cMkfuf1ynAab5DySGTw3s511WmjIWKDB+bUQO0t
 FlrMLIu6qe1konuJNumAe6jtpFUC1YAcc0uAIJVm6gBCpJZyQb7CO0BpN93YNqN9iVLk2j6Zr
 fzsyoLBKPpU6EMvL4kkIQS0P2kAHDiQcDX3+iA+Dyz+Nw1bJneV1xwLF1qKthaIlic5H7VwXl
 1j2Cb4uMIF2t/gSN+jNdd+3p8na/b0GvH35TUpm7TIIXZm7oveRV8FO4zC4KKzCO5nSguMmpa
 sPQHalY9ZXuAPmde6ZYaXx/MGgq98gSuYup8anTb8X8a4/uqG6uVl8Hht0yx3DXZHKn0X143P
 Ct6qYiQg4RJSCZAxZdkUB0AJSoP5JmHqpFQxh4zPMnKZ0dKaUsTKpHFX3+BmcIrOoCNhyKIT3
 BDVbxUo9JLmtl5RbaufsjHhz5T4TrWgdAMuCQlEEfn3gySdGEKCGACvb5cHYKBC77JZnBW5YY
 WRhSidSKC1iAMqf9CuDa+WaV3iiecO5vdOfOvieIEUagFlMGmHBt1YOdHG/TxGgJ3i+294T/r
 5HE3xpaXy39BNjKg5dBTlcnBwt2wiu+7Kx4U4Sg2xLtuqSMdhxYeaT1BvoFgdkHir1KQcfash
 IbazI5GpoCblu+ZTnvibg/CrveGLlxHho0xwXknVmPvWxyD9sZCIS33o8RBSA/YrEJJ2aNMMp
 gvbolSIYo6logiOu+jRUiOyjjdkm2h2fZp58lIp3CIBDhIGVVMu7fwjRB+raUqF3MLiv9ickh
 LFNTFIsqy3WJsHH+g66rvCklnqsH8GSW7sT7Z57KJhpSOHK/3TBOCA6ELw5VZC/7QhXVpou7J
 rbyxXwXKs9zDdNBDUF/A9Jq0MzU9R/ZO+eIq+IbeD2yf+psBuFRDXNpFLHF9PP3XT83FqEHDw
 Le0DarGM2j/qo30tEXlajyOBHy5Us/oBMMuWiczqJUrAqsGr/+LQQy/adS7Atrczro9ZkHqQF
 J6xHEDiif7RTBLWmBOmxt7G2cchbHSORTj6onHHG3Atwo9s7CnmRW5YNEvY78CFICzur/BtRI
 X1tsTpHIz6LUVNYWWcGP8vgrrDpDn9gq4PlI+XN7o428v8Txyp3PS3zsKW2GlVgtDzezPK/Gx
 U0wQEEsuo5DAX2kA7MXfW6FtEi/PQp0oj7IgxTAAeMgPBcWlF8cxsJqTQ3S/EkJOOWjzlJ86z
 kWIvZgPbzT5Prt7qMWzT4UpMT6+kiNQIm3h+T+vZj6x9bdp7xzPImFJmObrI+1eG4pB5NY/4D
 QRMyTu+IEjzi7vqquDVQmYi9UQ22FwvxA8bEahyU/2RQUpVeuPWH6vf1EoTvxGb7BhTpen1SQ
 dRuNP3m2Wtwd6bgNkbOETp7QSZxJdrOkCmYkdxVKuwSSOswIjfo3fykOGHWd+03vkJCWMjVkN
 IEkvb4Cot2GsSr84FImEOYudBrNtt14S1vDsg5VIlRKBA/P9cUS176fpssgBVycCTSeCD9w+9
 Jj7v8E3HY7eJX470QEp9clC/9mQRvrH4NARLF+fmdiXq+/9eazXwrsgZrp04R7Ve+gwQg2wh4
 /IqSdxKsMGrePdAxM8xVBldWJdsk4YCphtMG5JMnYS2r6DFpxti426mmdpXdujgzuYDv9F0Hr
 uIkfe8Ne0Y6bU+NZeOxJvlJxrbel6lqDcqTM27Zd3TjuttFS+T7Oa/q6ZzUbgULHIYfJODDVV
 +DjUF+V0Jxh9OMwJp9YybNGVusWLV+I2AgW3Me6Ma+GDppcSN/D7qlMM3+RputW5sneHFsU1G
 C4lWlhTfU1+xnn+mB+NopiEEaX7jkaqp1tI4adp0Y9bKHdcWagBfqXd0F60r5h7AdK3d0/d9a
 3kp5bpG1M8iIlL7ixTKiWVsabZReMgVZbIgO+eIH/XIs9RS4q8feWZO71Vb8MqNUrZRuX7FeJ
 0uBcXm4p2YhfZC1qvrPf/eBTkSqzh5kH1DVPV7jSwZ4E3Rg71Ip+FELMoHng4Ri+HYcYNjslS
 DzUu0dh+vy5wiPu9e+mgNgtxjhB7qbBUAQ4GCXh+tBG6Vbyqtu59b566uIpCjQwowBVPURSrz
 LLCFuoXHh0MM5JiR1K0IgQPOfcKv71iPpuhLg7yGqTw2VZZDmfPFsPb+e3oRlLuBRt0XD6Omw
 mtQg+Mv2CGm+T7AGQ2GT2e3WpIez3C8NWhz6Prn0Y4F9o//6YoZbDP+Qat0hm2uX1mjE/gl2K
 MgJxtxZGkcWJjdbQDCCkUve/l18IX6HimFaqrN8zH1bR2z2isGFu1e5eWjHi2N5gkN3cB/Bdd
 gEXyQO4LHB7G5IxN2/M7D8mF1dHhr7Tdd09Fajsso/vpFLoWW36qmbObXk4r4VPFGVT/1xzJ2
 hY7P82mRzTKtV4PeQLBrvWoTsjLWg3mDTiG38MFuxMIr2qyYcpVggOoaKZ9jNckhM0G4eS8Ek
 x09KdYZzbJ/jSRbziMVK+JDjxOWH7Tb3HEdK21U+CT6VrqOxkGd+FZ05RR4YXDK+4kZih74tu
 Z6OKsQWUJGVG7UBCtym71SBecqeI0A0k9lp3jMNkSgyW+OXskdOG6vJYEoRQ37RzP4Nk4eLXB
 CBEtgXT6NuQbvfABMmYWQxXbVWab5ZwjWaSi5dFxxij6IF4WT/ENQ5jhSZ+0qstEgvO9rWNS/
 MhHAGMSnA2BN7KXSaZ+wGzWLWo0cwg5c/oHdtctMCqxn0iAg2Ns+IJ3U86Zs90pmX/D5TyytI
 ogY/yp1cqFOYRt/oXG6PcVnYYCQyaSzOUKM/SQ8qnfmQAxePzB/SyRf8fTVtRGecGXU2ubkaO
 AnRo9fmLOyaGuAFpzZgQQTtIauXDNsW03Sx8t7I7xEVCdF6KE/SgrE1kAOmQ1t9MLeeFOWQIj
 vFiC8Wm0khNLuFmDHcmlpltLN2AjNUbNIpWKW7ojnlK+FjVdTNtdilZlj6OuDIB7j/rN29N2L
 rLKACzM/RgAOf9MjbC8iJKNoulRdaVQMEQYdrE9qS+PYaGtiXCvnfVwK3ljf3oxzpiFNF/2Pa
 nAEA64VMz5N0haFxEesICBMe0jjCUuMzuokMy+IkTRwSlOWjgELMHmiDu/QgwepsbcBNFJdhH
 DuAjZoYGMFUFge7hmMvohgMucOJhpAkUpE4cLSU4hdJhdLrCTXeFTbz6F7VSvNxT4Tg331Xag
 SgL7RGfRBfpp7yQQRAOgLDtFPsa40EG0CAYapIPzC/kTRwypfGqMjwc8tp55a1sfAupbIIHcX
 a3P4B2l5mDGR/J1XvbN4SN/IA9X/1mzagUTEPBQ7p5kLTLXN/lCe6PkQDaUIJR+aYBbWRpbYJ
 c2CyaYIbxJIW5xTdXSt1ogNVz/hpr2lTb5I3R6F3/Z0bc3sFtyQD5FpFramokFYZ5wVEQi8IG
 FETDAPuzjqJjODQ3EL+Om6M686Y6drmtfSlYFoP5KwlW8cJXgRXkvTtruLRUQAMM3/lh/X9M/
 raba/SqVy4zpxuEjXijJwb0KhBYLz5YZuQcLkR5c0YJ5JYSLWHefpfSh8/fsvdSbA4yIPXMVe
 qG08ePmI31bxhHVuXA0r1Zb7+j65oA7BY3PkCoR50zRoaVMLFg692Oo0J+Yv5XT8hLNCRQL6y
 bxIqcxwTzLBJkeo5wxV+ed35+iscA7f+8/1u5J+A3F2jl3VN1ObfmtQyx4AxJRgY02cGvkFnT
 LRT/QXq8yqQLzy2at8WpLv3sPTfUKPjq1iXPVVnkJq0F9wt1ord2Z2HFkiW0r/YDvjdnm0x/W
 l1A1d9LhW7mXokyyEZMmVHYQtdvJa+GT1+0cFVmeYTxqPDoW6lWVjxbMgC+AatvERhHxFZLSc
 3+qCRSmhI8WYm0coSJs+6T24c+yOku8ELW1iseI9F2XRit1s102T/4jXEuOB60RFLb+762XdU
 po6qdnxweRx+qBw8a67xdqHzffxTjGXO+L59oGyG5WCEbHoNRMlRuEm1ozdEHyX2wOkNjHRbP
 oTEuUO/TgWM4RN+RNOc2QgtYTzXy0DLLxKcrzpeipQjXy3juZEDuDgbx7c74ZxQmhs+V+FoIe
 9x1eZwfh9BauyOuYCO87+eFbh+Rw8+Bi3zVta9PoVcVsaluZmkXq6YvMmhmLtgXXB+YkTevg5
 Aof9eA2AF7Y6i1BoAmpwWGddhOJqKwHKBxpzBUPU95ydxSK9rpsLYpfRSeYij3eAH3Uv7wm2w
 Ye+g44kBE89gklhIhnbkb65YuahRYnW6ob8tGygsZ+zZa2UJ2Zzo3J2OhDr1X+j2UY/bIAlBW
 BqbA/g1wCu4/frPQ8o1fQuH2txBnnfQm7kVt5tJG7ErZKX++59X8Zgw+6fwNg76av/0jGZrdE
 VzV6EO0yAPFc2LJToSdUu7EBsJhM16gK23UufmpHsx091Qa7x80pNrNlUo+fEVxWyltklIhpI
 yZj1D6ri9by6c4zLU1DHHEkzoGTm1rLIg+7FijWedq4PmKNEFr/siaFnWuyQp2qhFrwZxAAAe
 ec9LZ4GZFB2bddLA03MHXiGthAuSkSXj/49QsXyqO/3l1P2juZKM1x0P0eJQpaVlsqFLrvcHN
 ZWVF2GWLUwiMvI/QSzz7tPBHHwjN+K5Q+vvYU72vQrV2IxIc3NE3FE+2XPvsvxh7Mits4d21n
 iIGHFOgPDY3qsVdZdOrGXnEUBYYVjmuN7LOdnUAe/qTnKVSzVfB2sMX6bC4WhvELENsQZN83R
 OlZaiGmAPOPszYJTvmmjeBTMmDZukuLqzxvaR8xT6wqpXpH2+ZVih3JXj62M79tE8fpHPyJKw
 nOkWwZ+Y7o7scvwKY1qor7sLGzBYCuV/cU8djV4InBTFe1xX5TIHsVk3oOHi/YhYxg/C7S26K
 m+dZJ0sg7gN+bfE55XqfjMJxpPZ7BAxK+oLYk2+DMEjGcuw0mz9mOv1CfeQDI8Z66hluIU75Z
 w2NmgOlHX5q99BwUEBUXBsIQpb065E5j4GjnsacEgRjiPLyLYcwJJ13WFFWO2ZLYQ6j30T/d+
 fL9SW6SUGvZbkBNjOySVQQeDRxLoEokdO+wu3h0x4iBJFjPsULxKzMNRNyDT7WJdQJqkw2jqX
 UuZkpnJF3cz+dbR8mh4cLjGh12ptiekzFJKmtUHptZgBli1xhUVLlMBeaa8Xe8puI0zN2YBir
 t7+JpoZHEIyojqA8nwTK55L7LxB7gKfg9S7myRIcp1pYrVgvdu2euuXj093UlYHX4z8IKRkPV
 jy0uBtdr507Sj9NA63gdC2vqcdekVYaPuNdA2brkz0HFtCKw30y07Gj0pHnx2rIS+tTbyYJDQ
 llyjv88rDeLsUzsJ0lyH+Xq9y3wMv5nFG8ixQ5awr1zDxUpanVRjNy0rOhNUXXAEENUzeoGpk
 ovxxTrlQ8E3R5+CMQntqHz9rjS39wgQ4bjZfNp3jIG+RgimsQSu0ZebGZmc2fDzX4ZV6dLI6U
 RCAfPWLBEXYc+LQD0pDj+ePAn9+SBFNqybN4EG3RbggCK3TerE980Of0Pckb3XnlPAgUlG/RN
 WIqN4voPrXTJCu8AFTb+dPOaloSuzSD/b7YBvcnQ0dmiLssW/uj1qfNcWwxZbOvfjUTS/c0RC
 D+4lCF5UstZUmZh/79EHBWxKMoiwmVkEkTs8sUbV2Rf5nVchVJ01Cigqphv42bGJSn9NZDOX/
 Q59p5xQEqFmYojIXDOyxc5YrXOGg22Ltje/w4ZZhvAFwg0tJy1W9dKDtlifQHf4Od25npe7Ao
 IFb+Te8E3aldInypd7/VoPv6TSfnWFbBFsKcmSElt8

Most of the series was already merged, only the last patch still
needed some changes.

Changes since v4:
- use plain int for counter variables
- drop already merged patches

Changes since v3:
- add Reviewed-by tag for Rong Zhang
- drop patch for the KTD202X driver (issue was already fixed)
- fix checkpatch issues
- replace if (ret < 0) with if (ret)

Changes since v2:
- fix issue inside KTD202X driver

Changes since v1:
- use READ_ONCE() inside brightness_hw_changed_show()
- fix possible deadlock in led_classdev_notify_brightness_hw_changed()
- set led_cdev->dev to NULL when initialization fails
- call device_set_node() after device_add()

Armin Wolf (1):
  leds: multicolor: Adjust maximum subled intensity during
    initialization

 drivers/leds/led-class-multicolor.c | 35 +++++++++++------------------
 1 file changed, 13 insertions(+), 22 deletions(-)

=2D-=20
2.56.1

