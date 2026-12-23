Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798037176;
	b=13PqwpwvkVP/tvuy92AvqYad1p1PR8JBPX5LLiQ0jHS6IQCmUeoCpzHS3i/5APnJQvwD
	 d/1uQbDM8QTvQDHOSgdYl/izXmii3KjvLk2nZo2/XXk+7/ToGuaWOKquJOps7YdenmZoR
	 BREkPuW3gka/O3bDPUG796kQkU+djS8uh6D+cLxWDZDIb2L6ON+T2Xo8WTyh+mGXV4L5E
	 s4JB6eO4EPw+lSvzRrBnMEVwr9ibf/TJYav7Aflznc+Wr8+69/0599/7XiQZ7Hpna6MOE
	 PblOO0I/iEy669BFpOiLGC2og81y7uot0JQG9ZL9GeN5p52yTAGNtXEVQZgt6iMScgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r7eWqVV7mF+Q5zmWG7ff8w6yUQhJKKt/x7r7qEDShRU=;
	b=NA5rHTDKT2rF0T/M9k3oiLTHmrT5daodJuvHTnlqfr4zGWvRm2HocydVktl9lASCkvXZ
	 y79doT2uMx5w6zDIwbd2oVW0vJra3cBBrAK4oqkSyhKyTxd7iiHSAYnz+SgXLwtn4T6bo
	 IML8zu6MA19WsrfpHvios0ic9pirvuyNzyiCKvEM1xF/rk+BKfDEX2mSfDbsQeyUqXhGJ
	 woUViRZU0V6hjo/1iJSLEgEUK3dpCx19GShk9w/sXgnUOVr8VmrJnelCCsE+hSccWFjvf
	 QO3nQfD9CIKeeVGtqS+6bjq0euptul4Nw8xpWgXHrFxMSwMjzKmgm7VR3qMUUORhc1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7jOF85B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A3C4606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A3C4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7jOF85B
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b91f27840cso3848557b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:46:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798037175; cv=none;
        d=google.com; s=arc-20260327;
        b=Ez+xZVND2P+fQiC+iTrOzlIYVsD3iKjW7o7a9IwMynmSJ6Pvxxx5brlo+ioMABaN1D
         5pMSIdlu/+C0LtLDcSxGkV77iQbNGlHHfFykGUHDplybp4HKD5Z8QtX4Ux2BuN0HDdvD
         kH6qnTWJ9d0G/PKnzx0MXtQSKEX2rxil5l0kbl7GUzsajI2mXE+qCFU0pUAI2+GoZXQF
         zt60IBWPX0iQ+VFpWBmoC0QpG9AQ2QZ2Iw4kZ4YtctntTa/K4mjUzZH6XPoaK2cpojzJ
         s9y79wD3A7bhHif1zrvroZW5ax28YDh4cLkOu9bzupNTQexZWVGHdp0nltpVn0KBwNEJ
         oVAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r7eWqVV7mF+Q5zmWG7ff8w6yUQhJKKt/x7r7qEDShRU=;
        fh=vrnxyfKX6ZoP2yZSJxlyckcfk5d3VjsiEYhYzTde3WM=;
        b=Tv104pf1nn1yQOy+F+if8ugQTx5o/tx1aRX+3ExVwYEuVYUF4v/HeoZ5cAKzbGCWGA
         ppu+hx/CobpJQKY2Dp67diFVIQBJiq616QSEaDx7vscsRyOvajES+T1TGSOzigh/Sdo7
         rHZ4FgJlUBlqV4qDjCXe89hz/U/L+GcjPP7lVcE6D976EZZTu55SexOfvAH/SvA0seEX
         Qrp+Cf16vP/Wuzup5kAMaQKr8GJLFNQt93/iyHoFVfGv9cGZPdxnNm/1395F67ziEePS
         7xYecApod/kBXNgdveEFM+PEpHu3Xqlnk7w56P9edI763vhK022yaBgCrnDdL4s9+3FZ
         XcBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798037175; x=1798641975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r7eWqVV7mF+Q5zmWG7ff8w6yUQhJKKt/x7r7qEDShRU=;
        b=N7jOF85BdM6kgzoGcYYy+TRSqU23WEp26Yv12ico8yVyevDQACb4ogL7g9b5X/b+U4
         qH7g192JfVNtmYgqFx4DzriKMAeBJoiniL/PmJ8MqZuXhYO+VdY/JUOZhrEQwckpsl9e
         Y9+j/hWwEWyZ76+avtD+JmVWjPoCASOkWPpUOc11YZopHL2pl8OYButWa8xGG68DHEtK
         GeP36QHGBEITJ/zOEDBLUn6+RBXL/DKRIzO47WLHjc6hP/S6n067l1ILg32YhGdDEDoR
         9a4QNtKLEsGy4zWFEAQdtboWqEj5Xx5pR/qq1bQ9OAzgwSBV6g/dkCbu2NemhbEmf1od
         yKNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798037175; x=1798641975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r7eWqVV7mF+Q5zmWG7ff8w6yUQhJKKt/x7r7qEDShRU=;
        b=QSXtFNkHgx/GudaBW2tLhvuO/vko1nNwSofmgB85WGyyZvGcZ5S0WUiRGq+LTkafM1
         p14d0Ujd3hyKCwukl2Hp0f/sCoTwz5ZykASWmhla/mr8dJIz9pzwaidPCS48rJKHDERb
         8a4vnQRXJIAuaj91IqYuIsiLtxzbapYVVZ8zZvGhwovSKhzpvT8CYsRSlvsaV3FhmTDO
         djsT+4r/Zd2akEhvPjXa502K1r0WPUNHxBkq9wXbz5My3VorkmWcgh/oG/qENJ1u9aXu
         fh+LRd4klTF8qwFpMYnjjfnaHLH3mABTydc9M7ex9xn2wVt3OUGoyih8BCBUWCEIctgM
         mWNQ==
X-Forwarded-Encrypted: i=1; AL+hErEi0Q7AUD7zvJMNkr+1NUOWLiQ+bBT78U404USWPm3xJemRf6wSAaPtb/Prt8slTMaSsR4IA+GxSm3sLcQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8qQAWbd7/9Z3afXnjDbw4z0aRNChQH9y9Q7pPU/bUDXXLUfnV
	MJSuSKwa1Ksi53bLntaKmGU+uoBPg7W+6i782RpAoDVthGbtRQql74W7YOE5F8p42NA3+MHdo/Q
	trxVPd8fxsUm7oZyb0rOkrgvDjZThjsA=
X-Gm-Gg: AZFdTZdBCSnSV1a204G1q63aCQrrbGIUUSl2xrP0AO1pOorHpiTVKillevwxJhevMZQ
	5xrfwckzU+YIL6tWIxmWyOxyoKIH1GVlsxLiTk2qEFKKRbgTecsilx6+DhKCgE0L8NoLgiM2Vcq
	JbVu0M2maW3LJjUo83PF/oD+LJvMIs1CWo5d6vjit1TDljxPAxfW8o1ctO48sUYe0gwKBSjyIBw
	KlPLvxPkdtUzIfjO3tn1FRdwnTktYVdTPd0Hma73v+slzw7iqesD0t3Gm6ISw880rsE/GaK1kDQ
	Ty6JjcjYeUqCUxc5BlCeIH5n/fWKQLsjhFHSU6s2YFvQMcRvXfQReUvF+GEmIfhXruoSI+TWIXg
	UryHNvX/MYKsUXJ3QouE3gTulFAKQXRqDXXCeN6a2iE/hQhtRqc4n4SJUwPQ=
X-Received: by 2002:a05:690c:dc9:b0:8b7:ec8e:7c49 with SMTP id
 00721157ae682-8b9192cbee9mr19162837b3.51.1798037174555; Wed, 23 Dec 2026
 06:46:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219081937.720847-1-l1za0.sec@gmail.com> <ayr5VmdfX23zpobN@kernel.org>
In-Reply-To: <ayr5VmdfX23zpobN@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Wed, 23 Dec 2026 22:46:01 +0800
X-Gm-Features: Aa3M54oEWJT-lauTISb0EEmlnxEvteJvWMPIWI3cQc4Jt4bSEEMtmQkKAKZrr90
Message-ID: <CAAwbnpfy7H6x0ZSpE6bGr3-fD6KWk+Z5BxiwYSLu4ZmHqzR73A@mail.gmail.com>
Subject: Re: [PATCH] tpm: nuvoton: balance IRQ disable after a raced interrupt
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, ae878000@gmail.com, mhun512@gmail.com, 
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 6:27=E2=80=AFAM Jarkko Sakkinen <jarkko@kernel.org>=
 wrote:
>
> On Sat, Dec 19, 2026 at 04:19:37PM +0800, l1za0.sec@gmail.com wrote:
> > From: Haocheng Yu <l1za0.sec@gmail.com>
> >
> > An interrupt can arrive after the wait expires but before disable_irq()=
.
> > The handler also disables the IRQ, leaving its disable depth at two.
> > After synchronizing with the handler, detect this race and balance the
> > extra disable so future commands can enable interrupts.
> >
> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > Fixes: 705c4ed06433 ("tpm: tpm_i2c_nuvoton: disable IRQ on wait timeout=
")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
>
> I checked this through in detail because your resource manager change
> was unconsidered.
>
> I think this holds but this would help:
>
>   Caller                       IRQ                    IRQ depth
>
>   enable_irq()                                        0
>   Wait expires                                        0
>                                priv->intrs++          0
>                                disable_irq_nosync()   1
>   disable_irq()                                       2
>   enable_irq()                                        1
>
> Also, check that I got it right at first. Did not spend enormous
> amount of time so mistakes are possible.
>
> > ---
> > diff --git a/drivers/char/tpm/tpm_i2c_nuvoton.c b/drivers/char/tpm/tpm_=
i2c_nuvoton.c
> > --- a/drivers/char/tpm/tpm_i2c_nuvoton.c
> > +++ b/drivers/char/tpm/tpm_i2c_nuvoton.c
> > @@ -184,6 +184,10 @@
> >                       return 0;
> >
> >               disable_irq(priv->irq);
> > +             if (priv->intrs !=3D cur_intrs) {
> > +                     enable_irq(priv->irq);
> > +                     return 0;
> > +             }
> >               if (rc < 0)
> >                       return rc;
> >       } else {
> >
> > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> > --
> > 2.43.0
>
>
> Br, Jarkko

Thanks for checking this. I agree with your analysis.

I added a deterministic runtime reproducer and testing notes to verify the =
fix.

The test uses a QEMU 10.0.3 TCG x86_64 guest running Linux 7.4.0-rc7,
based on commit 9e74372f2d5d53703018ea93805f0f3315399193, with two
vCPUs and 512 MiB of RAM. It calls the actual compiled driver wait function
and registers the actual driver interrupt handler on a fresh kernel
IRQ descriptor,
using a tpm_chip allocated by tpm_chip_alloc(). A small test irq_chip recor=
ds
line enable/disable callbacks.

A kprobe at disable_irq() entry injects one simulated IRQ assertion
after the wait
has expired but before the caller changes the disable depth. It
dispatches through
generic_handle_irq() only while the test line is enabled. The real
handler increments
intrs and calls disable_irq_nosync(); the harness does not directly
modify intrs or
IRQ depth. IRQF_NO_AUTOEN preserves the initial depth of one.

Without the patch, all five fresh boots returned -ETIMEDOUT on the
first wait despite
handling the injected IRQ (intrs =3D=3D 1). Each of the three subsequent
waits also timed
out. No further enable callback occurred, and intrs remained one,
consistent with
depth remaining at two after the race and the next enable_irq() being unabl=
e to
unmask the line.

With the patch, all ten fresh boots returned success on the first wait
and on all three
subsequent waits. The subsequent interrupts were dispatched only when
the test line
was enabled. intrs advanced from one to four, and enable/disable callback c=
ounts
advanced together from one to four. No WARNING, Oops or panic was observed.

The test results are also consistent with your analysis.

The reproducer consists of init.c, tpm_irq_probe.c, Kbuild, build.sh
and run-qemu.sh.

Build the kernel with:

CONFIG_TCG_TPM=3Dy
CONFIG_TCG_TIS_I2C_NUVOTON=3Dy
CONFIG_I2C=3Dy
CONFIG_KPROBES=3Dy
CONFIG_KALLSYMS_ALL=3Dy
CONFIG_MODULES=3Dy
CONFIG_DEBUG_FS=3Dy

Then run:

make O=3D<build> bzImage modules
KERNEL_BUILD=3D<build> ./build.sh
./run-qemu.sh /path/to/bzImage /tmp/guest.log

The full reproducer:

=3D=3D=3D=3D=3D init.c =3D=3D=3D=3D=3D

#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdarg.h>
#include <stdio.h>
#include <string.h>
#include <sys/mount.h>
#include <sys/reboot.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <unistd.h>

#ifndef SYS_finit_module
#define SYS_finit_module 313
#endif

static void say(const char *format, ...)
{
char buffer[1024];
va_list args;
int length;

va_start(args, format);
length =3D vsnprintf(buffer, sizeof(buffer), format, args);
va_end(args);
if (length <=3D 0)
return;
if ((size_t)length >=3D sizeof(buffer))
length =3D (int)sizeof(buffer) - 1;
(void)write(STDOUT_FILENO, buffer, (size_t)length);
}

static void power_off(void)
{
fflush(stdout);
sync();
(void)reboot(RB_POWER_OFF);
for (;;)
pause();
}

int main(void)
{
int fd;
int rc;
int error;

say("TPM_IRQ_RUNNER_BEGIN\n");
(void)mkdir("/proc", 0755);
(void)mkdir("/sys", 0755);
(void)mkdir("/dev", 0755);
(void)mount("proc", "/proc", "proc", 0, NULL);
(void)mount("sysfs", "/sys", "sysfs", 0, NULL);
(void)mount("devtmpfs", "/dev", "devtmpfs", 0, NULL);
fd =3D open("/tpm_irq_probe.ko", O_RDONLY | O_CLOEXEC);
if (fd < 0) {
say("TPM_IRQ_RUNNER_MODULE_OPEN_FAILED errno=3D%d\n", errno);
power_off();
}
errno =3D 0;
rc =3D (int)syscall(SYS_finit_module, fd, "", 0);
error =3D errno;
say("TPM_IRQ_RUNNER_MODULE_LOAD rc=3D%d errno=3D%d\n",
   rc, rc < 0 ? error : 0);
close(fd);
sleep(1);
say("TPM_IRQ_RUNNER_RESULT=3D%s\n", rc =3D=3D 0 ? "COMPLETED" : "MODULE_FAI=
LED");
say("TPM_IRQ_RUNNER_END\n");
power_off();
return 0;
}

=3D=3D=3D=3D=3D tpm_irq_probe.c =3D=3D=3D=3D=3D

#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/interrupt.h>
#include <linux/irq.h>
#include <linux/irqdesc.h>
#include <linux/kprobes.h>
#include <linux/kthread.h>
#include <linux/platform_device.h>
#include <linux/tpm.h>
#include <linux/wait.h>
#include <linux/delay.h>
#include <linux/atomic.h>

/*
 * Restricted runtime harness for the Nuvoton TPM I2C wait/interrupt race.
 *
 * The real tpm_chip and a real kernel IRQ descriptor are used.  The IRQ is
 * backed by a tiny test irq_chip that only records enable/disable, like a
 * controller input line with no other users.  The actual compiled driver
 * wait function and interrupt handler are resolved by symbol lookup.
 *
 * A kprobe at disable_irq() injects one simulated assertion of the input
 * line at the timing boundary: the wait has already timed out, but the
 * failure path has not yet disabled the line.  The injection is dispatched
 * through generic_handle_irq() to the actual registered handler, only whil=
e
 * the test line is enabled.  Recovery attempts likewise assert the line
 * only when it is enabled; no state variable of the target is modified.
 */

struct nuvoton_priv {
int irq;
unsigned int intrs;
wait_queue_head_t read_queue;
};

typedef int (*wait_for_stat_fn)(struct tpm_chip *chip, u8 mask, u8 value,
u32 timeout, wait_queue_head_t *queue);

/* Exported by drivers/char/tpm/tpm-chip.c; its prototype is in the driver'=
s
 * private tpm.h rather than include/linux/tpm.h.
 */
extern struct tpm_chip *tpm_chip_alloc(struct device *pdev,
      const struct tpm_class_ops *ops);

static struct platform_device *probe_pdev;
static struct tpm_chip *probe_chip;
static struct nuvoton_priv *probe_priv;
static wait_for_stat_fn target_wait;
static irq_handler_t target_handler;
static int test_irq;
static atomic_t line_enabled =3D ATOMIC_INIT(0);
static atomic_t enable_callbacks =3D ATOMIC_INIT(0);
static atomic_t disable_callbacks =3D ATOMIC_INIT(0);
static atomic_t injected =3D ATOMIC_INIT(0);
static atomic_t recovery_dispatches =3D ATOMIC_INIT(0);
static atomic_t armed =3D ATOMIC_INIT(0);
static bool inject_kprobe_registered;
static struct task_struct *recovery_task;

static void test_irq_enable(struct irq_data *data)
{
(void)data;
atomic_inc(&enable_callbacks);
atomic_set(&line_enabled, 1);
}

static void test_irq_disable(struct irq_data *data)
{
(void)data;
atomic_inc(&disable_callbacks);
atomic_set(&line_enabled, 0);
}

static struct irq_chip test_irq_chip =3D {
.name =3D "tpm-irq-probe",
.irq_enable =3D test_irq_enable,
.irq_disable =3D test_irq_disable,
};

static const struct tpm_class_ops dummy_ops;

static unsigned long find_symbol(const char *name)
{
struct kprobe kp =3D { .symbol_name =3D name };
unsigned long address;
int ret;

ret =3D register_kprobe(&kp);
if (ret < 0) {
pr_err("TPM_IRQ_HARNESS find=3D%s ret=3D%d\n", name, ret);
return 0;
}
address =3D (unsigned long)kp.addr;
unregister_kprobe(&kp);
return address;
}

/*
 * Called immediately before the driver's disable_irq() body.  At this
 * point wait_event_interruptible_timeout() has returned zero, the hardware
 * line is still enabled and the driver's disable has not incremented the
 * depth.  Dispatch the real registered handler exactly as an asserted IRQ
 * would, only if the virtual input line is enabled.
 */
static int inject_before_disable(struct kprobe *probe, struct pt_regs *regs=
)
{
(void)probe;
if (regs->di !=3D (unsigned long)test_irq)
return 0;
if (atomic_cmpxchg(&armed, 1, 0) !=3D 1)
return 0;
if (atomic_read(&line_enabled)) {
unsigned long flags;

atomic_inc(&injected);
local_irq_save(flags);
generic_handle_irq(test_irq);
local_irq_restore(flags);
}
return 0;
}

static struct kprobe disable_probe =3D {
.symbol_name =3D "disable_irq",
.pre_handler =3D inject_before_disable,
};

static int recovery_irq_thread(void *arg)
{
(void)arg;
while (!kthread_should_stop()) {
if (atomic_read(&line_enabled)) {
unsigned long flags;

atomic_inc(&recovery_dispatches);
local_irq_save(flags);
generic_handle_irq(test_irq);
local_irq_restore(flags);
break;
}
usleep_range(50, 100);
}
return 0;
}

static void log_result(const char *tag, int attempt, int rc)
{
pr_info("TPM_IRQ_%s attempt=3D%d rc=3D%d intrs=3D%u line_enabled=3D%d "
"enable_callbacks=3D%d disable_callbacks=3D%d injected=3D%d "
"recovery_dispatches=3D%d\n",
tag, attempt, rc, probe_priv->intrs, atomic_read(&line_enabled),
atomic_read(&enable_callbacks), atomic_read(&disable_callbacks),
atomic_read(&injected), atomic_read(&recovery_dispatches));
}

static int run_probe(void)
{
const u32 first_timeout =3D msecs_to_jiffies(10);
const u32 recovery_timeout =3D msecs_to_jiffies(300);
int rc;
int attempt;
int successes =3D 0;
int timeouts =3D 0;

probe_pdev =3D platform_device_register_simple("tpm-irq-probe",
    PLATFORM_DEVID_NONE,
    NULL, 0);
if (IS_ERR(probe_pdev))
return PTR_ERR(probe_pdev);
probe_chip =3D tpm_chip_alloc(&probe_pdev->dev, &dummy_ops);
if (IS_ERR(probe_chip)) {
pr_err("TPM_IRQ_HARNESS tpm_chip_alloc=3D%ld\n",
      PTR_ERR(probe_chip));
return PTR_ERR(probe_chip);
}
probe_priv =3D kzalloc(sizeof(*probe_priv), GFP_KERNEL);
if (!probe_priv)
return -ENOMEM;
init_waitqueue_head(&probe_priv->read_queue);
dev_set_drvdata(&probe_chip->dev, probe_priv);
probe_chip->flags |=3D TPM_CHIP_FLAG_IRQ;

test_irq =3D irq_alloc_descs(-1, 0, 1, NUMA_NO_NODE);
if (test_irq < 0) {
pr_err("TPM_IRQ_HARNESS irq_alloc_descs=3D%d\n", test_irq);
return test_irq;
}
probe_priv->irq =3D test_irq;
irq_set_chip_and_handler_name(test_irq, &test_irq_chip,
     handle_simple_irq, "tpm-irq-probe");
rc =3D request_irq(test_irq, target_handler, IRQF_NO_AUTOEN,
"tpm-irq-probe", probe_chip);
if (rc) {
pr_err("TPM_IRQ_HARNESS request_irq=3D%d irq=3D%d\n", rc,
      test_irq);
return rc;
}

pr_info("TPM_IRQ_PROBE_BEGIN irq=3D%d wait=3D%px handler=3D%px "
"intrs=3D%u line_enabled=3D%d enable_callbacks=3D%d "
"disable_callbacks=3D%d\n",
test_irq, target_wait, target_handler, probe_priv->intrs,
atomic_read(&line_enabled), atomic_read(&enable_callbacks),
atomic_read(&disable_callbacks));
/* Fresh descriptors start with disable depth one. IRQF_NO_AUTOEN
* keeps the driver's normal "disabled by handler" starting state.
*/
atomic_set(&armed, 1);
pr_info("TPM_IRQ_INJECTION_ARMED at_disable_irq irq=3D%d "
"timeout_jiffies=3D%u\n", test_irq, first_timeout);
rc =3D target_wait(probe_chip, 0x90, 0x90, first_timeout,
&probe_priv->read_queue);
log_result("FIRST_DONE", 0, rc);
if (rc =3D=3D -ETIMEDOUT)
timeouts++;
else if (rc =3D=3D 0)
successes++;

for (attempt =3D 1; attempt <=3D 3; attempt++) {
pr_info("TPM_IRQ_RECOVERY_BEGIN attempt=3D%d timeout_ms=3D300 "
"intrs=3D%u line_enabled=3D%d\n",
attempt, probe_priv->intrs, atomic_read(&line_enabled));
recovery_task =3D kthread_run(recovery_irq_thread, NULL,
   "tpm-irq-recover");
if (IS_ERR(recovery_task)) {
pr_err("TPM_IRQ_HARNESS helper=3D%ld\n",
      PTR_ERR(recovery_task));
return PTR_ERR(recovery_task);
}
rc =3D target_wait(probe_chip, 0x90, 0x90, recovery_timeout,
&probe_priv->read_queue);
kthread_stop(recovery_task);
recovery_task =3D NULL;
log_result("RECOVERY_DONE", attempt, rc);
if (rc =3D=3D -ETIMEDOUT)
timeouts++;
else if (rc =3D=3D 0)
successes++;
}

pr_info("TPM_IRQ_PROBE_END successes=3D%d timeouts=3D%d intrs=3D%u "
"line_enabled=3D%d enable_callbacks=3D%d disable_callbacks=3D%d "
"injected=3D%d recovery_dispatches=3D%d\n",
successes, timeouts, probe_priv->intrs,
atomic_read(&line_enabled), atomic_read(&enable_callbacks),
atomic_read(&disable_callbacks), atomic_read(&injected),
atomic_read(&recovery_dispatches));
if (timeouts =3D=3D 0 && successes =3D=3D 4 && probe_priv->intrs =3D=3D 4)
pr_info("TPM_IRQ_PROBE_PATTERN=3DRECOVERED_ALL_COMMANDS\n");
else if (timeouts =3D=3D 4 && successes =3D=3D 0 && probe_priv->intrs =3D=
=3D 1)
pr_info("TPM_IRQ_PROBE_PATTERN=3DSTUCK_AFTER_RACE\n");
else
pr_info("TPM_IRQ_PROBE_PATTERN=3DUNEXPECTED\n");
return 0;
}

static int __init tpm_irq_probe_init(void)
{
unsigned long wait_address;
unsigned long handler_address;
int rc;

wait_address =3D find_symbol("i2c_nuvoton_wait_for_stat");
handler_address =3D find_symbol("i2c_nuvoton_int_handler");
if (!wait_address || !handler_address) {
pr_err("TPM_IRQ_HARNESS missing wait=3D%lx handler=3D%lx\n",
      wait_address, handler_address);
return -ENOENT;
}
target_wait =3D (wait_for_stat_fn)wait_address;
target_handler =3D (irq_handler_t)handler_address;
rc =3D register_kprobe(&disable_probe);
if (rc < 0) {
pr_err("TPM_IRQ_HARNESS register_kprobe=3D%d\n", rc);
return rc;
}
inject_kprobe_registered =3D true;
rc =3D run_probe();
if (rc)
pr_err("TPM_IRQ_HARNESS run_probe=3D%d\n", rc);
return rc;
}

static void __exit tpm_irq_probe_exit(void)
{
if (inject_kprobe_registered)
unregister_kprobe(&disable_probe);
}

module_init(tpm_irq_probe_init);
module_exit(tpm_irq_probe_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("Restricted Nuvoton TPM I2C IRQ wait race runtime harnes=
s");

=3D=3D=3D=3D=3D Kbuild =3D=3D=3D=3D=3D

obj-m +=3D tpm_irq_probe.o

=3D=3D=3D=3D=3D build.sh =3D=3D=3D=3D=3D

#!/usr/bin/env bash
set -euo pipefail
here=3D$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
out=3D"$here/artifacts"
stage=3D"$out/module-src"
kernel=3D${KERNEL_BUILD:?set KERNEL_BUILD to the prepared kernel build dire=
ctory}
cc=3D${CC:-gcc}
mkdir -p "$out"
rm -rf "$stage"
mkdir -p "$stage"
"$cc" -static -O2 -Wall -Wextra -Werror -o "$out/init" "$here/init.c"
file "$out/init"
sha256sum "$out/init"
cp "$here/tpm_irq_probe.c" "$here/Kbuild" "$stage/"
make -C "$kernel" M=3D"$stage" modules
cp "$stage/tpm_irq_probe.ko" "$out/tpm_irq_probe.ko"
sha256sum "$out/tpm_irq_probe.ko"
root=3D"$out/initramfs-root"
rm -rf "$root"
mkdir -p "$root"
cp "$out/init" "$root/init"
cp "$out/tpm_irq_probe.ko" "$root/tpm_irq_probe.ko"
chmod 0755 "$root/init"
chmod 0644 "$root/tpm_irq_probe.ko"
touch -d @0 "$root" "$root/init" "$root/tpm_irq_probe.ko"
(
cd "$root"
find . -print0 | LC_ALL=3DC sort -z | cpio --null -o --format=3Dnewc --owne=
r=3D0:0
) | gzip -n -9 > "$out/initramfs.cpio.gz"
sha256sum "$out/initramfs.cpio.gz"
gzip -t "$out/initramfs.cpio.gz"
rm -rf "$root"

=3D=3D=3D=3D=3D run-qemu.sh =3D=3D=3D=3D=3D

#!/usr/bin/env bash
# Boot one fresh networkless software guest with the fixed initramfs.
set -uo pipefail
here=3D$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
kernel=3D${1:?missing bzImage}
log=3D${2:?missing output log}
limit=3D${QEMU_TIMEOUT_SECONDS:-45}
mkdir -p "$(dirname -- "$log")"
test -r "$kernel"
test -r "$here/artifacts/initramfs.cpio.gz"
set +e
timeout --foreground --signal=3DTERM --kill-after=3D2s "${limit}s" \
qemu-system-x86_64 \
-machine q35 -accel tcg -cpu max -m 512M -smp 2 \
-kernel "$kernel" -initrd "$here/artifacts/initramfs.cpio.gz" \
-append "console=3DttyS0 rdinit=3D/init panic=3D1 loglevel=3D7 printk.time=
=3D1" \
-display none -serial stdio -monitor none -no-reboot -nic none \
</dev/null >"$log" 2>&1
rc=3D$?
set -e
printf 'QEMU_EXIT=3D%s\n' "$rc" | tee -a "$log"
exit "$rc"


Best regards,
Haocheng, Yihe
