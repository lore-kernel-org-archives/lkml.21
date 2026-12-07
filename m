Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681949;
	b=mCt1KrZfUJaNd0M+vu4ueHu9VRZwfJNSCBILkcvr2qtVg9G4BRSaMSwUw9z0tsNSsled
	 ADjlbXLqJVviLxbS4AhgtCRc2MbwA5Fm95kvQeOE8G8FzYlb+ZiXyoDO/owJxz6+4EMjL
	 lRqur7IcOpI8/8mBkSY6WIf6THgXHzh1br5doKCZ5SQg8WcYvaSd9WMrJMc7I46oPpKv0
	 MxobUNw2GyzBGIWuQ+z3dvE1kMFYJWCke0g81km2nQYw/0igOCYWBn8/t25nYgjaiuEjf
	 VHUMKIMru3Z6LR1fc16ZNM2akIYyBR19v+nYN84RU+pSAf1RttBpjksHscOTrNEbyNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ruKY78bsshqwuXsViSd7B46TxDjpyQbaGsJAEl4xLIo=;
	b=eMZkYW8nShPjxLD+VmsvE+/GGtlySindtJ04LutuaBnGMgAz1UrA7a0qpOl02vvO7nil
	 LbRDjn7EItcW4DEacSshV+/NbtTFfYoFuOWSbrn+kANlD/5jaqljvRH/iLhMPN5bqGS1z
	 XHTi66OSWT7mzVB4hej4QRWRTT2vVZX6CefkxsIhyoRpfWD5TBzbLpsU83xiRDi3amrjH
	 9h37kZPkTzwABFCX3WlQ9TQijIAnzMypDSgO1ByOeaPFygR5QdZYryHFTkyWIBWNEwIbh
	 eA1mFkJl7kV9i6gVhK+GbBK5JhkylBMBuHvVvlIXH08buSgrwcQ41dp6wismzYsqSTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="gZeH/5sb";
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB691606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB691606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gZeH/5sb
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so4740490a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796681947; x=1797286747; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ruKY78bsshqwuXsViSd7B46TxDjpyQbaGsJAEl4xLIo=;
        b=gZeH/5sbLz+GT2L1G6D1JB+98omm3x/JrZo/eWitPcPlsZDh3o+i1hqYl8m6iZJwTy
         PZWuW5JJI43SJgVAsHD8TrvlIlVW+EFfoF/cV1c8uRCl8dqj/YYv/dScO7J1pi4V31A3
         NbZ0eR4H5ou/TbCwVpc23M87FTzyYL0jLJPDg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681947; x=1797286747;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ruKY78bsshqwuXsViSd7B46TxDjpyQbaGsJAEl4xLIo=;
        b=tf6XZP4MrpW6HM41wrhmTTHZQDZXmrkLVB6tXsrLHqGRzsr1eKW94ZsjkcN9nNEvQU
         EPWWIWdDJxljQXOwZfitWkHT3CF0WNB81KtU1nxNwVnjTwrUZ2sHnRsziioRBouovpFN
         NnZZQgCpZDOtGO/bdsLS2pNxiRwZT5m+EBXx82SQOzQjzqGCArvJyqWjlafq45hIj4/d
         Ahiq80tAZWHPk5TimuSH9F6LpZejIEPm6nDZdIfobNWDB9CPHiEzUWh1JGR2EUhpLyKS
         POWpeL9b2/G3XvlidYwYM2uQ7NPvafXbJV/eWNRxB/D5AQWNDgBweINhoLmq7FRpf/BW
         PodA==
X-Forwarded-Encrypted: i=1; AL+hErELT9blEQOKzL2gtVYHrS8uxh5YU4mrUAQFlqBEd7lZDqt3LPpl/vkT6dI+HrmqKhmQ7esRIEPsKUlBFOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1uxhhGey9NdVPa4B4fnoy0gY646mfrIbzzgGtLG4hqkhGKIWK
	CneEhHW71uLBWPcHIyp/f3KLe5vkS3HpHqnKXYLt20M25YPh6CTet9qv0yPmui4Qb8bNuCWOK8H
	hbh9ti+3W
X-Gm-Gg: AZFdTZeu+csnUnwfKMXmx4BuDyeFEAW0AkHqIT4TyurpZr8aNEU9LzcD5yleFlaeHqV
	QNNOeCqnB9YS/4/7AKnXPpRGdjln3zd2CfJKclCUi3/qfuEqAzvmkg1W0dVtydx3dFLJnxz972a
	JHNr3MIRT6AfQdItzQHnKPgDDVNYrplOGlVNgRNyr2aXuE/ybhILv3RT3lwaX0P6NRQ7BAsY//b
	zjuAPYNemKcLrWaFa7gCP4yj3zuRQ3PqVi38ah+Tb7ixotw7msox6vab31PnwPHA22eMPnN2u08
	QE5ouW5mPEYAaJD5HusWd5ivcrZcJf4RK4m9LtgK5ac8f1WcQt1UegAnCvlGVzDx/L4fYO+iRm6
	TOQU4fCn+8qJAaBmYWff6+7+iM/OMRYOFNLGenNNIbXjEzbPYgnRYSaoaTbRVn34HVCvFWeuEfd
	tVL9sXk14hNDg0Baslz52DhkXYG89Wmzqoaccw0SBjiD9l01rh3TJ+54ur7IWs7tUxDN2NEnAvs
	/3hTo5RdgER/UM2qqfZ9LsFve51zJhLTOGPpTSLTZA53et9vtjGVwJFUCjTQGWv5SAO6ULWxapU
	orsFdN5ATkiulJeMYKSrOQsU7mbVtJuE21TjgDGQD2aNE30/KrjKbpQWW5rONmh3OMk=
X-Received: by 2002:a05:6402:4598:b0:6bc:3127:db89 with SMTP id 4fb4d7f45d1cf-6bcc213f1c9mr6077677a12.27.1796681946987;
        Mon, 07 Dec 2026 14:19:06 -0800 (PST)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com. [209.85.128.53])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3619393a12.34.2026.12.07.14.19.04
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:19:06 -0800 (PST)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso34892225e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:19:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE3VyZZVUE31a9St8j6HkSGkVVnmPcxKFl9XIiLd8JYVFcTIQuIjrcaRK/hPnIBBlgQIAEpTP7jjpSo1D8=@vger.kernel.org
X-Received: by 2002:a05:600c:3b04:b0:4bb:db77:2a5f with SMTP id
 5b1f17b1804b1-4bbeb8bcf84mr226170615e9.28.1796681943713; Mon, 07 Dec 2026
 14:19:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023235408.3063350-1-dianders@chromium.org>
 <20261023165211.v2.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid> <CABb+yY3KCJkdVZ6Q0bHFKXYCmW=7-HVQATBTqMv+FJcAvD4ynw@mail.gmail.com>
In-Reply-To: <CABb+yY3KCJkdVZ6Q0bHFKXYCmW=7-HVQATBTqMv+FJcAvD4ynw@mail.gmail.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 7 Dec 2026 14:18:52 -0800
X-Gmail-Original-Message-ID: <CAD=FV=VTOhySvhz5dzBUJQi9AdBu02xgP_SZMFWEjL8ncuHbBg@mail.gmail.com>
X-Gm-Features: Aa3M54oMgRGlk6zuA5omvUB2EetTx5vkhzx9eA3wQIXw7MmqctYPgMs9QG0lgCo
Message-ID: <CAD=FV=VTOhySvhz5dzBUJQi9AdBu02xgP_SZMFWEjL8ncuHbBg@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] mailbox: goog-mba: Introduce the goog-mba mailbox driver
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Joonwon Kang <joonwonkang@google.com>, Subhash Jadavani <sjadavani@google.com>, 
	Peter Griffin <peter.griffin@linaro.org>, Lucas Wei <lucaswei@google.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Brian Norris <briannorris@chromium.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	Kees Cook <kees@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jassi,

On Sun, Dec 6, 2026 at 9:24 AM Jassi Brar <jassisinghbrar@gmail.com> wrote:
>
> > +config GOOG_MBA_MBOX
> > +       tristate "Google Tensor MBA Mailbox"
> > +       help
> > +         An implementation of the Google MailBox Array (MBA) driver present in
> > +         Google Tensor SoCs starting with Laguna (G5). It is used for
> > +         inter-processor communication between the application processor and
> > +         co-processors.
>
> Add `depends on ARCH_GOOGLE || COMPILE_TEST`, `depends on OF`, and
> `depends on HAS_IOMEM` so this DT-only driver isn't exposed
> unconditionally on all architectures / non-OF configs.

Done in v3.


> > +       bool queue_mode;
> > +
> > +
> double blank line. checkpatch would catch such issues

Removed in v3.


> > +#undef TRACE_INCLUDE_PATH
> > +#define TRACE_INCLUDE_PATH ../drivers/mailbox
>
> Relative to include/trace/define_trace.h, the kernel root is ../../,
> and not ../, right?

Right, ../drivers/mailbox only happened to work because -Iinclude is on
the compiler search path. Fixed to ../../drivers/mailbox in v3.


> > +#include <linux/mfd/syscon.h>
> > +#include <linux/regmap.h>
>
> Aren't <linux/mfd/syscon.h> and <linux/regmap.h> unused? You may need
> to directly include <linux/bits.h>, <linux/device.h> etc

Yes, those were leftovers from the downstream driver. Removed the unused
headers and cleaned up the direct includes in v3.


> > +#define CLIENT_MBA_IP_VER              0x30
> > +#define CLIENT_NUM_MSG_REG             0x34
> ...
> > +#define MBA_IP_INCREMENTAL_VER_MASK    0xffff
>
> Many of these macros are unused. Perhaps more platforms' support is upcoming?

Yes, some are for newer IP versions or the secondary doorbell bank that
aren't supported yet, and were left over from the downstream driver.
Removed the unused macros for now; they can be added back when support
for those features lands.


> > +       int i;
>   nit: `unsigned int i` to match `reqs_completed` (same in
> goog_mba_handle_rx_interrupt).

Done (and in goog_mba_mbox_init() as well).


> > +       struct goog_mba_rx_msg msg = {
> > +               .payload = goog_mbox->rx_buffer,
> > +               .payload_words = goog_mbox->rx_payload_words,
>
> hmm... the payload can be upto 256, right?  If so, it truncates 256 to
> 0 because goog_mba_rx_msg.payload_words is u8. Maybe have a second
> look at all u8 defines.

Right. 256 overflows u8 to 0. Changed payload_words to u16 in both
struct goog_mba_tx_msg and struct goog_mba_rx_msg (those were the only
two u8 fields in the driver), and added a sanity check that the hardware
buffer size is at most 256 words.


> > +       if (goog_mbox->queue_mode) {
> > +               goog_mbox->rx_idx = (goog_mbox->rx_idx + goog_mbox->rx_payload_words) %
> > +                                   goog_mbox->msg_buffer_words;
>
> with this, wouldn't trace_goog_mba_process_q_rx log the NEXT slot's index?

Yes, it should be traced before advancing rx_idx (matching send_data_q).
Fixed in v3.


> > +       if (msg) {
> > +               struct goog_mba_tx_msg *mba_msg = msg;
> > +
> > +               payload_words = mba_msg->payload_words;
> > +               payload = mba_msg->payload;
> > +               is_init = mba_msg->init;
> > +       }
>
> maybe also validate with  if (payload_words && !payload) return -EINVAL;  ?

Done in v3 (along with rejecting the init flag outside queue mode, and
guarding memcpy() in the tracepoints so zero-payload transfers don't
call memcpy(..., NULL, 0)).


> > +       if (goog_mbox->active_chans++ == 0) {
> > +               writel(ENABLE_HOST_AUTO_ACK | CLIENT_IRQ_MASK_MSG_INT | CLIENT_IRQ_MASK_ACK_INT,
> > +                      goog_mbox->iomem + CLIENT_IRQ_CONFIG_OFFSET);
>
> In queue mode, should we really unmask MSG_INT for TX-only mailboxes?
> or ACK_INT for RX-only mailboxes?
> I would use Gemini-Neon,  you perhaps Plutonium ;) , to enumerate
> various configurations and have a close look at the state-machines.

Right, in queue mode we should only enable ACK_INT (plus
ENABLE_HOST_AUTO_ACK) on TX-only mailboxes and only MSG_INT on RX-only
mailboxes, while keeping both enabled for non-queue mailboxes (which can
be half-duplex or bidirectional doorbells).

Doing a closer walk through the queue-mode state machine also turned up
a few related edge cases that I fixed in v3:
- Mask CLIENT_IRQ_STATUS in goog_mba_isr() to the enabled direction bits
  so a raw status bit for an unused direction is never dispatched (in
  particular, dispatching a spurious MSG_INT on a TX-only queued mailbox
  after chans[0] is freed while another slot is active would dereference
  a NULL chans[0].cl), and bound the queued RX drain loop to one full
  hardware queue per IRQ.
- In goog_mba_handle_tx_interrupt(), take goog_mbox->lock with
  spinlock_irqsave (safe under threadirqs), pop all completed tx_fifo
  entries into a staging array under the same lock acquisition that
  updates goog_mbox->outstanding_msgs (avoiding a window where
  tx_fifo_rd_idx lags outstanding_msgs), and leave
  goog_mbox->outstanding_msgs unchanged if hardware reports an
  unexpectedly larger count.
- Track active channels in a bitmap under goog_mbox->lock so
  goog_mba_shutdown() can reject late sends (including from an in-flight
  ISR's tx_tick()/msg_submit()), clear any in-flight tx_fifo entries
  belonging to the channel being freed, synchronize_irq() if other
  channels remain active, and clear CLIENT_IRQ_CONFIG then poll
  CLIENT_OUTSTANDING_MSG == 0 when the last channel shuts down.
- In goog_mba_startup(), when active_chans transitions from 0 to 1,
  fail with -EBUSY if hardware still reports outstanding TX messages,
  reset tx_fifo/tx_idx/rx_idx while the IRQ is disabled, clear any stale
  ACK_INT (leaving MSG_INT intact), and write CLIENT_IRQ_CONFIG.
- In queue mode, write TX init messages at slot 0 (and reject
  overlapping init/regular sends while an init or prior TX message is
  in flight), and add a reset_queue output flag to struct
  goog_mba_rx_msg so clients can reset rx_idx to 0 on a remote reset.


> > +       index = (res.start & 0x1ffff) / 0x1000;
>
> maybe avoid magic constants. Also should this requirement be somehow
> specified in the DT binding?

Taking a closer look at this caught a bug too: masking the translated
physical address with 0x1ffff breaks on MBA instances whose client
region base is not 128 KiB aligned (such as GSA and some Aurora
instances on Laguna). In v3, I read the untranslated child reg offset
via of_property_read_u32_index(np, "reg", 0, ...), divide by a named
CLIENT_REG_STRIDE (0x1000) constant with alignment and global-register
bounds checks, and documented the 0x1000-byte stride and index mapping
in the DT binding.


> > +       ret = devm_request_irq(dev, goog_mbox->irq, goog_mba_isr,
> > +                              IRQF_NO_SUSPEND | IRQF_NO_AUTOEN,
> > +                              NULL, goog_mbox);
> > +       if (ret)
> > +               return dev_err_probe(dev, ret, "%pOFP: Failed to request interrupt\n", np);
>
> I think it would be neater to move the irq-request after setting up
> buffers and locks, and just before registering the controller.

Done in v3 (this also ensures devm teardown frees the IRQ before
rx_buffer and tx_fifo).


> > +       if (platform_get_resource(pdev, IORESOURCE_MEM, 1)) {
> > +               mba->global_iomem = devm_platform_ioremap_resource(pdev, 1);
>
> Feels like we can avoid looking up IORESOURCE_MEM index 1 twice

In v3, to address Krzysztof's feedback on the DT binding, the global
register region is now required for google,lga-mailbox-array (we can
make it optional later if/when newer SoCs without global registers are
added). That lets goog_mba_probe() map it in a single
devm_platform_get_and_ioremap_resource(pdev, 1, &global_res) call and
also gives us the size for bounds-checking global register reads.


> > +static struct platform_driver mba = {
>
> How about `goog_mba_driver` instead of generic 'mba', for consistency ?

Done in v3.


> > +#include <linux/types.h>
> > +
>
> a top-level kernel-doc header for structures here?

Added top-level kernel-doc headers for the structs in goog-mba-message.h
(and goog-mba-priv.h) and verified with scripts/kernel-doc -none -Wall.


> > +       /** @payload_words: The number of 32-bit words in the payload. */
> > +       u8 payload_words;
>
> HW and DT bindings allow up to 256 words, but u8 can carry only upto
> 255. similarly in rx_msg.

Changed both to u16 in v3 as noted above.

Thanks for the review! I'll send v3 shortly.

-Doug
