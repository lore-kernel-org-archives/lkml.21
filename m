Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822393;
	b=FK+bKnpCSDp9l3dvQGd3EktILGJYXd07PmxLvJAXMDz5dzGvWqhbGG8iFC1795jpubNh
	 9O+0N9sJ1YNajQ3/uFOUTqU7Nafsa+2n7zT8GCtvSr5V8OWtVzjA5LZMQx/Ly0ZTfLulq
	 TZS+491NDsxA6u0otzwIRWTI8xf5IetHEN/Ib1esiD7NswAM6fgLyXi91+y7HQXs8UcpM
	 h+83qnKL6rUPy+hSVWGpRFy6pNh99+5CXn4V/UEo5JQP2lD48alF4HM8hC7Fxd7Hr3ZcT
	 J1S3WfYUFhtxgXtOaTpgLY74JQaQHkKd/iJCnkDa+khflEWFCL4BitSrh6kUKtlnt/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822393;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=SDd8Wfu7RcHWqCQkzGvG35zW5znzIJLFuZIV9xmP20k=;
	b=xGqQCPGb8BTX86DaRMzp8xq8/DAMnvaA1Pxjn6gdVcS7h9pnW6pr+2ksPdxJOiiekZMl
	 8lgZZ5Qqr2vLv5BptGuUAd+RrCmewK3bbYD/CBA0dYnOl8u4Jmlm43gf3L0eWaK27/vZq
	 8iYO3kfuTiIOjX4NDZcbRjssLAoKwz6snY9xKT1Rj5AhT9xBuS2gJXmeF+t765GsiPMMd
	 cGqBu0KlzVe798OccJZAFWQZ/SMSFL9fYIdq9BtOMeLmB1n+TBXFO8twKTqcLKju02jPb
	 G56jDyLnTbJDRdbF1a1QYk2CkbEWzV371EKIs09fGhaXj8Hu/d4dnPIGRYi9f6jV25A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA8D606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFA8D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7cc3eb09dd2so255057137.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:19:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822392; x=1797427192;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SDd8Wfu7RcHWqCQkzGvG35zW5znzIJLFuZIV9xmP20k=;
        b=hdjIo+EMfGigiIfQBhoMns7SbhmugfitwKxLEcKsAGbYPCWgAAyHRXSLopgmq60F5p
         kbolhIsBV79oc63CbLGZm1V/l363FQyh9cbplf4jU80nhSEu13I44GwhLKkg04drV1rW
         mGUPFIE1QAhApTP+4+GI7AEF9AIDiBELY38ZX1HDicNICNYVuSDC8BVZBFZtCEfOthz+
         u9GcsL0+s/2tjBp7IM0zLGu+0hAOhJRb3Fysa+UqAhi2nDiXlxIZqxOADgXHPDUj2sDz
         uCeLihkqQl5NPhE32mCgytkkQpcaAmX1HyYp9pKWZacBdIXLMmEBrfoY0jPTxxi6FJzh
         8/bQ==
X-Forwarded-Encrypted: i=1; AL+hErF7xyuoAxiRPYBGXvaPq+A61vm+pj83F1ybwRTfkaHLylBJ7oI/w5KPC6KxOrUp8uBP5jvAh/uCxQ0YcMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/7lkRsY/W42PQWQ1aycVDhkMjWpgUEl6L5/UMSZoInkli7AY7
	gMdgt4QSwMdazK8Zat7afhRvo3wbJKc+kkExbxhcB8kpI/Vwn+p+7a6Dvn626bGS
X-Gm-Gg: AZFdTZf8Eyb6mbiEyAQimE1bbcnDkUFnerReK6Ot3uiIXyp+cuq6GCoez0Ur4irmhHC
	fp75s6RfwCqQzM38ltDmiwTTKfv7Gx4BvHso377+SiGKSNJTAkHhxOpBd2kRT+tP5iqC25nKxm1
	8jxWtJG5pgk/WJifm2l4w9UXBZxjFMza91ugDL4TJiqyQ56Ev2FKGC+SIGFUEUVSneduYiV8xqU
	GuNIRYLDinq2VNvmpJ8xpxA5fAcwxo/9CyOD/NtHVxm+CAznntnxG5RIdx4fFijqRV8qU9FTQxN
	nmr/S5naSwzAMPG+SS963QSIeVOtJqlEmcxP80v5+JkTaTIFYerNgmorjJnHT8QIGZuKivuuRbp
	ytoCWQ2RMRXwQtGnv+SH0L4tdfhRstxTatmjSXM8z8IfyAgphGVRcSmItH1cvjmg5Q9LVpzn8o7
	ZpujG1uRDM9PPTnhJAj32Zbq2Z5zIgzjul6a+NVmLKZldYzQ+uoaq8J8DBQ5LgYJuR1yXDhkQJL
	OTEyVwIAPiK78Elmd+MQH2r8+ehA4DE0BfXI0kpWMvjsWcRcznuNmmBlFLYoLGdahTIG+A3ppf8
	uhmckLR0oBy3E+HMDO1oNwryVCNybOrXd8tqlVDwaYF4HRyYw+z0/29oegtlD57g2A==
X-Received: by 2002:a05:6102:5127:b0:7d6:e716:8e05 with SMTP id ada2fe7eead31-7db48ae04f1mr838798137.5.1796822391685;
        Wed, 09 Dec 2026 05:19:51 -0800 (PST)
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com. [209.85.222.51])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1102ac54bsm754416241.7.2026.12.09.05.19.51
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 05:19:51 -0800 (PST)
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-9851592ada1so163381241.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:19:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGTs+2z68eYZGSLAE6gSgWermcAwDIXJ2ehuogc56flxasTkWw8b/Hhm57T1aB6KFOy6y0mLPXRRdy/p5U=@vger.kernel.org
X-Received: by 2002:a05:6102:5106:b0:7d0:3ed0:c61d with SMTP id
 ada2fe7eead31-7db48adecd4mr864926137.2.1796822391235; Wed, 09 Dec 2026
 05:19:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205063914.2524991-1-praneethb2002@gmail.com>
In-Reply-To: <20261205063914.2524991-1-praneethb2002@gmail.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 9 Dec 2026 14:19:39 +0100
X-Gmail-Original-Message-ID: <CAMuHMdW+fjozYc6kNogmjNDd2AKJu8zaKQ30iEAjc3Rm=ra45Q@mail.gmail.com>
X-Gm-Features: Aa3M54rPDfDUKi4Ypdeqdv1cxwaoHJ3ZOx9v0RXDNyq7HxkzzbFvABhtUOMjVeE
Message-ID: <CAMuHMdW+fjozYc6kNogmjNDd2AKJu8zaKQ30iEAjc3Rm=ra45Q@mail.gmail.com>
Subject: Re: [PATCH] ata: pata_parport: fix FIFO drain to read 4 bytes at a time
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>, stable@vger.kernel.org, 
	linux-ide@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Praneeth,

On Sat, 5 Dec 2026 at 07:39, Praneeth Balasubramanian
<praneethb2002@gmail.com> wrote:
> pata_parport_drain_fifo() flushes incoming data on the error recovery
> path by calling the protocol driver's read_block() with count = 2. The
> kbic driver requires count to be a multiple of 4. Modes 1 and 5 of
> kbic_read_block() loop count / 4 times. With count = 2 the loops do
> nothing and no data moves. DRQ never clears and the drain loop runs to
> its 64K limit. It reports 65536 bytes drained even though nothing was
> read.
>
> frpw.c and epat.c are worse. Their mode 5 handlers write to
> buf[count - 4]. With count = 2 that is two bytes before the two-byte
> junk buffer on the stack. Each drain call underwrites the stack below
> that buffer.
>
> Read 4 bytes per iteration into a u32 and advance count by 4. All
> protocol drivers treat count as a byte count. The value 4 is a valid
> multiple for the byte, 16-bit and 32-bit transfer modes. The drain now
> moves data in every mode and the reported byte count matches what was
> read. In frpw.c and epat.c the write lands inside the 4-byte buffer.
>
> This was found by an LLM-based audit that checks code against the rules
> stated in kernel comments.
>
> Fixes: 246a1c4c6b7f ("ata: pata_parport: add driver (PARIDE replacement)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>

Thanks for your patch, which is now commit d931ef03ae50ff7f
("ata: pata_parport: fix FIFO drain to read 4 bytes at a time")
in libata/for-next.

> --- a/drivers/ata/pata_parport/pata_parport.c
> +++ b/drivers/ata/pata_parport/pata_parport.c
> @@ -300,7 +300,7 @@ static void pata_parport_drain_fifo(struct ata_queued_cmd *qc)
>         int count;
>         struct ata_port *ap;
>         struct pi_adapter *pi;
> -       char junk[2];
> +       u32 junk;

Yeah, kbic_read_block() may access buf using 32-bit accesses,
requiring 32-bit alignment.

>
>         /* We only need to flush incoming data when a command was running */
>         if (qc == NULL || qc->dma_dir == DMA_TO_DEVICE)
> @@ -308,10 +308,14 @@ static void pata_parport_drain_fifo(struct ata_queued_cmd *qc)
>
>         ap = qc->ap;
>         pi = ap->host->private_data;
> -       /* Drain up to 64K of data before we give up this recovery method */
> +       /*
> +        * Drain up to 64K of data before we give up this recovery method.
> +        * Read 4 bytes at a time: some protocol drivers (kbic) require
> +        * count to be a multiple of 4.
> +        */
>         for (count = 0; (pata_parport_check_status(ap) & ATA_DRQ)
> -                                               && count < 65536; count += 2) {
> -               pi->proto->read_block(pi, junk, 2);
> +                                               && count < 65536; count += 4) {

+= sizeof(junk)

> +               pi->proto->read_block(pi, (char *)&junk, 4);

sizeof(junk)

>         }
>
>         if (count)

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
