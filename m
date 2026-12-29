Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798519827;
	b=n73+ZzNs659eS94pphSG92kzEN953M9QcANOwXyGKYeMiVpp1i9p1wv0OWAQ9zGQeiKu
	 0cc3vBHk3XdvdZXM0WnwchFgMXYuG6Vf93mv1MjEcENAnOobY2VLUNB6vg1drLGqwxoER
	 ggzehYYYYh7ROSDJ7hHqu/ZtrmWfd97iyUHmKM1NYJN6VwrLVv8j9Fcp4LHiVV4J8OH9W
	 YezpdwZfi17vIuMZI91R2n3w7H5OoQODFi2RpdIHHUOzFqAfGxRyh81cd9cwO3U7XRhiY
	 IU/71UcMPq4s0HAXadm4BtRI8aqc2/+vj4m3rpyNn1DEtoFg8/5cVQFUxQwHX0HJi9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eZ75bsEbKk9O9RpleocPAnjsyRCVtbKcV+BIY48nLlU=;
	b=LFpdId09MhwlFA7ZxTRQYuIeY2RehL1bSD7bu7blGgxPoblKSj7pGUB9AYAKWKa+M8rr
	 jM2+xnNEw//gcXe5C0Sn1PnlwRg5R8ig3Oh7nQlvJts8/FeFNfglZOPHcp3DMo/u7j0A4
	 2YCjfZE2HGtz9gZr54f00GyWs5yNsU24jQVUXs8LCC1IU+u2BsPlPRpwLn1RBkAIfgVJG
	 1X5c5+GxnPwps0vG51/1GUaMAaWeLfRdlwiOMIrG9uN67T+Q5/hGBfHN+HuL5lakEpXgz
	 H0nvZjy65Yt7n8bgeRtvcWj+yoakuNxlflT3YRUoDFQbMItPrhokaZb6cb8xfwEC1cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMmd0Sx8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 922D5606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 922D5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMmd0Sx8
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so6241223b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:50:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798519826; cv=none;
        d=google.com; s=arc-20260327;
        b=JltDk9BrGc4A98sXj+YLk6LQ7WIjk94sXaSj+yCPc8laDBjfRcpXIlhrRZL1bb8ccK
         WrfClDE7A/Q3eG0VjOTMu0YwKJzw6ra3N9HF7P7Tk+zkGURu1Li+QLEd9/G4CNirxsbB
         fcKNTCrChrW6f3ftoAlTEIUm7tBkAO+6hul1q/kNLpQyfwaf0UNC4SpNhVPYhUweTVQR
         4b2iqMrRXgbWJfViy9+my32sHn3IP1jk7v3+uTNpU7x5sYp/qkI4RLK9tHNkl1qk0Ybs
         JFybhreZ8nE4KFKFT5zYSpxMSHkTNOjsEUkl6/viw+MrjpWeiQDd5zp+Sx/YqW8Ee63e
         8xyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eZ75bsEbKk9O9RpleocPAnjsyRCVtbKcV+BIY48nLlU=;
        fh=6JDzbgxKCenOGNBpbaKufB3JeQ5ek8KJAxfV03hVfK0=;
        b=dkagHxaWTj87n8BVQi1HuAvaiEyeIbApgHYvui/lGaSujzQIWUXgPMgZOeHyMEbqrm
         mdhkef4NT0NYfBNO8E+Cm7spfqrVLwZZoSP2lAnUh9CcckTLFr5S8xTvo7+CQ8vPu9eU
         6vofcY0o5Y6luqhv9w1LMSUkMzSV92TU9x1BgVS3nUAcQBQ/7mR3pfvjdRs4Qp6gMUax
         lMDshBVLCP0KcpDDnINVEaJAyRWuyetqUEoGGdHOzVDid160OtfBxNqAzsi+fOtmdsv8
         7lDQQbWHkJiU1t6iM6oSdd6XG9PyqJaJliwpx9Q80+Z8k9bK9KTWt9zRjIFQrpXLXOWL
         Mcgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519826; x=1799124626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eZ75bsEbKk9O9RpleocPAnjsyRCVtbKcV+BIY48nLlU=;
        b=PMmd0Sx8lSYDCHoclp3gd1In56simz1rZU49ISi/jixMQAW16W1coVVnFpMXk9FlyK
         LJaEdtB5X7nwS9ITdrFhh10eyNAyXUukOHSxz6ENay9Du9Qdrd2C9lek1OC0lX6f6PsZ
         ApukZNWHAMtrZwyHoPMV+DDvDxJtZSgzcZFWgAQ7yDVrt/KhxkWHK6Y06lCqO9WlNpce
         dgouDShAxZ/RWoahVOThwCwC1IjRO3Whg3ij0KlI6oHtngX/yxkyNns5TNmEJDtTbMLe
         BE6UMw821ZSgMp1jMI462+jaKiA51w8Uk7o/t0FF/7eLSD/pP4cvvTY/BNmwxtmRRZCT
         v4jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519826; x=1799124626;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZ75bsEbKk9O9RpleocPAnjsyRCVtbKcV+BIY48nLlU=;
        b=S/hbPVhM6YikOOg1NitNIDAQma8UYholG1nQRsAKC2jzReNMOrAUXNoVNw9UExtGC8
         veVJtwljtSHe8aY6Dnco0Z8GAUNVz2HL9uyp9jSmOe9DwfzJcMQEpevw2D06xCBwFmCV
         KtUsC/W16ebUoaL7k2m8eBr75tknM/5tHfr851Z9IjVSOUteWXXhoICVGf0dKB+/uBr/
         9xboAkdxgty0QuNj1oSbhI13JVaLbGy12LV1cDiKrLF3GqE2B9LgJImpmkflAhURGRIH
         +fAKxS12kN8qrVLz8RatiZEiFdm83s4NpFgPW14HRVW3yoKmTzKG0bcw4jw16pLCfeEt
         GRPQ==
X-Forwarded-Encrypted: i=1; AL+hErEd8hJVZhEO1ehQaEr9Lkpk5cIhHXEjx0JMHfH9hxoJKP+g1YowesPGndXiaKTBYoxZxF/FWPQGRqGxclk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1BxXvbKFsnR4BXTFUA48K+oB7YKBTSZnGL1nIWeTDcwnf1mVQ
	s7ASfysZVFS0GIIMDI7OoVd+YCcwaw8oEgbu1T7G0yYP/fjiA8N23/TGg5k9+jhjcbGMFRepe2Y
	VnSypz8HMXAk5d0kDu4fBGlE/lMpDGcM=
X-Gm-Gg: AZFdTZeVTWQKxWXhRlXaaQOq2TDo2RLRL1jJvw8MJ0P9CfW8HqqfdI+iWdffY/1PSrO
	/VDBTIw8vpkm2EDxGv7CeZ0I+axKOLXTBn2WEkyo+F9zyEWlMBcMgyHVk6gNZU0KH4lWHGAW3XO
	6vXAxElQQdt0oE54Pd2st710Skel3nJd9AqXrOLxWCnByDW0lH1Mx//oR6DdEiTct00QEJmrtCf
	mAWkxnn72EQL6lWzwtgIX/eCbdBIaANJ24/fUCjg5HSO/gOELZPx6xg41GKq6+dhsTi5QDiGo0F
	Z047wPyIkaei+egBCy0IDv8t7ygS28ncttuoAFQBoh7gy1tMBEAhciDXb135XEYfrN5A09WFw+e
	wjjkWKQROKsg+VbG7nFDrPEAdbnKJLMSLeIK+cwWkbvHgxU+SRnFHtJKRubM=
X-Received: by 2002:a17:90b:39a4:b0:3bc:8d0a:ff57 with SMTP id
 98e67ed59e1d1-3bc8d0b020fmr4342821a91.50.1798519825789; Mon, 28 Dec 2026
 20:50:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219230347.56003-1-green.koala2979@fastmail.com>
In-Reply-To: <20261219230347.56003-1-green.koala2979@fastmail.com>
From: Derek John Clark <derekjohn.clark@gmail.com>
Date: Mon, 28 Dec 2026 20:50:14 -0800
X-Gm-Features: Aa3M54oh0g-4KMdm0NmvhrLTSaMx-vyOlnDYn-lcqEZD0UKYS7l6QEaIFYwurLk
Message-ID: <CAFqHKTn08ew-JB-J2cN+B-bwOFKwL32kh9mreAA8CkhZJM8J=Q@mail.gmail.com>
Subject: Re: [PATCH v7] HID: hid-msi: Send a uevent when the MCU changes the
 mode by itself
To: Ana Veto <green.koala2979@fastmail.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
	Kenhou Iijima <kenhou@kenhou.net>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 3:03=E2=80=AFPM Ana Veto <green.koala2979@fastmail.=
com> wrote:
>
> While View+LB is held, the MCU of the MSI Claw changes the M-key
> function by itself every one or two seconds, and the controller can end
> up in desktop mode. The MCU reports each change in an unsolicited
> GAMEPAD_MODE_ACK. The driver stores the new values but does not tell
> userspace, so udev rules that set xinput mode and macro M-keys again
> (for example InputPlumber's) do not run until the next probe.
>
> Emit KOBJ_CHANGE from delayed work when a report that the MCU sent by
> itself has changed the stored mode or M-key function. Each report that
> the MCU sends by itself starts the 2.1 s delay again, so a held View+LB
> raises one event, after the keys are released. Store the values after a
> successful SWITCH_MODE write, so that the driver's own writes raise no
> event. When a report comes in during the write, read the state back and
> emit the event. Read the state before each write as well, so that the
> field that is not written keeps the MCU's value. A failed read fails the
> write.
>
> Tested on an MSI Claw 8 EX AI+ (0db0:1901) with a v7.3.6-based kernel
> and InputPlumber's rules. Mode reports that the MCU sent after
> SWITCH_MODE and query reports written to hidraw, 1 s apart as in a real
> hold and 2 s apart, raised no event while the reports came and one event
> 2.13 s and 2.15 s after the last report. Desktop mode set the same way
> raised one event, and the rule wrote xinput. Writes through sysfs raised
> no event.
>
> Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
> Co-developed-by: "Derek J. Clark" <derekjohn.clark@gmail.com>
> Signed-off-by: "Derek J. Clark" <derekjohn.clark@gmail.com>
> Signed-off-by: Ana Veto <green.koala2979@fastmail.com>
> ---
>
> Notes:
>     Based on hid.git for-next with the series "MSI Claw suspend, resume a=
nd ROM commit fixes" (v5) and "HID: hid-msi: Guard against delayed 0x06 MCU=
 ACKs" (v7) applied, in this order. This patch depends on the second patch:=
 without it, a second ACK of SWITCH_MODE can complete the read-back after a=
 raced write before the MCU's answer.

Hi Ana,

I just posted a v6 that adds a conflict with your patch. For v8 of
yours please rebase and keep my resync recheck first (a reset mid-send
means the re-read is pointless), then follow with your race block.

Thanks,
Derek

>     https://lore.kernel.org/r/cover.1797555152.git.derekjohn.clark@gmail.=
com
>     https://lore.kernel.org/r/20261219155933.21417-1-kenhou@kenhou.net
>
>     v7: rebased onto the two series above, as Derek J. Clark asked in the=
 v6 review. In claw_remove(), the mode event is cancelled after the removal=
 of the commit attribute group. The series moved the resync check in claw_s=
witch_mode() under mode_lock. That check stays, and the same check before t=
he read of the state returns -EAGAIN during a resync with no query to the M=
CU, as in v6.
>     https://lore.kernel.org/r/20261215183142.777920-1-derekjohn.clark@gma=
il.com
>
>     v6: emit the event once, 2.1 s after the last report that the MCU sen=
t by itself, as Derek J. Clark proposed in the v5 review. In v5, each repor=
t of a held View+LB raised an event, and the rules acted while the keys wer=
e still held. A failed read-back after a raced write is logged at debug lev=
el. A change that only the answer to the driver's own read shows (at probe =
or on a read of the attributes) raises no event now, as Kenhou Iijima propo=
sed (in v5, one at once): in the test, no event came after such a read or a=
fter the next report of the MCU, which changed nothing. With the race force=
d in a test build, the read-back got the MCU's mode report, and one event f=
ollowed 2.11 s later. The commit message is shorter.
>     https://lore.kernel.org/r/20261201012520.2314069-1-derekjohn.clark@gm=
ail.com
>     https://lore.kernel.org/r/20261201164926.12921-1-kenhou@kenhou.net
>
>     v5: read the state from the MCU before each SWITCH_MODE write. In v4,=
 when the read-back after a raced write failed, the stored state stayed the=
 one from before the write, and the next write of the other field sent that=
 old value back (CodeRabbit review of the OGC copy of v4: https://github.co=
m/OpenGamingCollective/linux/pull/137#pullrequestreview-5931619122). Tested=
 on the Claw with the race and a failed read-back forced in a test build: w=
ith v4, an M-key function write followed by a gamepad mode write set the ol=
d M-key function again; with v5, the written one stayed. The two longer com=
ments are one line each now. The tool trailer of v4 is gone, as the current=
 checkpatch rejects that tag; tool use is in the last paragraph.
>
>     v4: if a GAMEPAD_MODE_ACK comes in during the SWITCH_MODE write, the =
driver now reads the state back and emits the uevent. In v3 such a report r=
aised no event when it carried the state from before the write, and the sto=
red state could stay wrong, so a later change by the MCU could go unreporte=
d as well (Sashiko review: https://lore.kernel.org/r/sashiko-outbox-215202@=
kernel.org). Tested on the Claw with the report forced into the write: with=
 v3, no event in 2 of 2 runs; with v4, an event in 4 of 4.
>     v6: https://lore.kernel.org/r/20261214020148.29140-1-green.koala2979@=
fastmail.com
>     v5: https://lore.kernel.org/r/20261117132448.57489-1-green.koala2979@=
fastmail.com
>     v4: https://lore.kernel.org/r/20261115142110.65521-1-green.koala2979@=
fastmail.com
>     v3: https://lore.kernel.org/r/20261115032314.7094-1-green.koala2979@f=
astmail.com
>     v2: https://lore.kernel.org/r/20261114221440.12580-1-green.koala2979@=
fastmail.com
>
>     Claude Code (claude-opus-5-5, effort xhigh) wrote v1 to v5 and the ch=
angelog, applied the changes from the v5 review, rebased v7 and ran the tes=
ts on the Claw.
>
>  drivers/hid/hid-msi.c | 88 ++++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 86 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index 13c9afa..308ccf5 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c
> @@ -378,6 +378,9 @@ struct claw_drvdata {
>         /* Gamepad Variables */
>         enum claw_mkeys_function_index mkeys_function;
>         enum claw_gamepad_mode_index gamepad_mode;
> +       struct delayed_work mode_event; /* uevent when the MCU changes th=
e mode */
> +       bool mode_event_owed; /* Change owed to userspace, guarded by mod=
e_lock */
> +       unsigned int mode_reports; /* Mode reports stored, guarded by mod=
e_lock */
>         u8 m1_codes[CLAW_KEYS_MAX];
>         u8 m2_codes[CLAW_KEYS_MAX];
>         u8 rumble_intensity_right;
> @@ -421,19 +424,57 @@ static int get_endpoint_address(struct hid_device *=
hdev)
>         return -ENODEV;
>  }
>
> +static void claw_mode_event_fn(struct work_struct *work)
> +{
> +       struct delayed_work *dwork =3D container_of(work, struct delayed_=
work, work);
> +       struct claw_drvdata *drvdata =3D container_of(dwork, struct claw_=
drvdata, mode_event);
> +
> +       /* The timer can also run out on reports that changed nothing. */
> +       scoped_guard(spinlock_irqsave, &drvdata->mode_lock) {
> +               if (!drvdata->mode_event_owed)
> +                       return;
> +               drvdata->mode_event_owed =3D false;
> +       }
> +
> +       kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
> +}
> +
> +static void claw_queue_mode_event(struct claw_drvdata *drvdata)
> +{
> +       guard(spinlock_irqsave)(&drvdata->registration_lock);
> +       /* Pairs with smp_store_release from cfg_setup_fn and claw_remove=
 */
> +       if (smp_load_acquire(&drvdata->gp_registered))
> +               mod_delayed_work(system_dfl_wq, &drvdata->mode_event,
> +                                msecs_to_jiffies(2100));
> +}
> +
>  static int claw_gamepad_mode_event(struct claw_drvdata *drvdata,
>                                    struct claw_command_report *cmd_rep)
>  {
> +       bool changed;
> +
>         if (cmd_rep->data[0] >=3D ARRAY_SIZE(claw_gamepad_mode_text) ||
>             !claw_gamepad_mode_text[cmd_rep->data[0]] ||
>             cmd_rep->data[1] >=3D ARRAY_SIZE(claw_mkeys_function_text))
>                 return -EINVAL;
>
>         scoped_guard(spinlock_irqsave, &drvdata->mode_lock) {
> +               changed =3D drvdata->gamepad_mode !=3D cmd_rep->data[0] |=
|
> +                         drvdata->mkeys_function !=3D cmd_rep->data[1];
>                 drvdata->gamepad_mode =3D cmd_rep->data[0];
>                 drvdata->mkeys_function =3D cmd_rep->data[1];
> +               drvdata->mode_reports++;
> +               if (changed && drvdata->waiting_cmd !=3D CLAW_COMMAND_TYP=
E_READ_GAMEPAD_MODE)
> +                       drvdata->mode_event_owed =3D true;
>         }
>
> +       /* The MCU also changes the state by itself, e.g. on View+LB. Any=
 report
> +        * it sends on its own pushes the event back. The caller holds cm=
d_lock
> +        * for the waiting_cmd read.
> +        */
> +       if (drvdata->waiting_cmd !=3D CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE=
)
> +               claw_queue_mode_event(drvdata);
> +
>         return 0;
>  }
>
> @@ -944,15 +985,27 @@ static int claw_hw_output_report(struct hid_device =
*hdev, u8 index, u8 *data,
>  static int claw_switch_mode(struct hid_device *hdev, enum claw_mode_fiel=
d field, u8 val)
>  {
>         struct claw_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +       unsigned int reports;
> +       bool raced;
>         u8 data[2];
> +       int ret;
>
>         guard(mutex)(&drvdata->cfg_mutex);
>
> +       /* Pairs with smp_store_release in cfg_setup_fn and claw_resume *=
/
> +       if (smp_load_acquire(&drvdata->resync))
> +               return -EAGAIN;
> +
> +       ret =3D __claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_READ_GAME=
PAD_MODE, NULL, 0, 25);
> +       if (ret)
> +               return ret;
> +
>         scoped_guard(spinlock_irqsave, &drvdata->mode_lock) {
>                 /* Pairs with smp_store_release in cfg_setup_fn and claw_=
resume */
>                 if (smp_load_acquire(&drvdata->resync))
>                         return -EAGAIN;
>
> +               reports =3D drvdata->mode_reports;
>                 switch (field) {
>                 case CLAW_FIELD_GAMEPAD_MODE:
>                         data[0] =3D val;
> @@ -965,8 +1018,35 @@ static int claw_switch_mode(struct hid_device *hdev=
, enum claw_mode_field field,
>                 }
>         }
>
> -       return __claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SWITCH_MOD=
E, data,
> -                                      ARRAY_SIZE(data), 0);
> +       ret =3D __claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SWITCH_MO=
DE, data,
> +                                     ARRAY_SIZE(data), 0);
> +       if (ret)
> +               return ret;
> +
> +       /* The driver's own change is no change to report */
> +       scoped_guard(spinlock_irqsave, &drvdata->mode_lock) {
> +               raced =3D drvdata->mode_reports !=3D reports;
> +               if (!raced) {
> +                       drvdata->gamepad_mode =3D data[0];
> +                       drvdata->mkeys_function =3D data[1];
> +               }
> +       }
> +
> +       /* A report during the transfer can be older or newer than the wr=
ite */
> +       if (raced) {
> +               ret =3D __claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_R=
EAD_GAMEPAD_MODE,
> +                                             NULL, 0, 25);
> +               if (ret)
> +                       dev_dbg(&hdev->dev,
> +                               "Failed to re-read the mode after a raced=
 write: %d\n", ret);
> +
> +               scoped_guard(spinlock_irqsave, &drvdata->mode_lock)
> +                       drvdata->mode_event_owed =3D true;
> +
> +               claw_queue_mode_event(drvdata);
> +       }
> +
> +       return 0;
>  }
>
>  static ssize_t gamepad_mode_store(struct device *dev, struct device_attr=
ibute *attr,
> @@ -2465,6 +2545,7 @@ static int claw_probe(struct hid_device *hdev, u8 e=
p)
>         INIT_DELAYED_WORK(&drvdata->cfg_resume, &cfg_resume_fn);
>         INIT_DELAYED_WORK(&drvdata->cfg_setup, &cfg_setup_fn);
>         INIT_DELAYED_WORK(&drvdata->rgb_queue, &claw_rgb_queue_fn);
> +       INIT_DELAYED_WORK(&drvdata->mode_event, &claw_mode_event_fn);
>
>         /* For control interface: open the HID transport for sending comm=
ands. */
>         ret =3D hid_hw_open(hdev);
> @@ -2548,6 +2629,9 @@ static void claw_remove(struct hid_device *hdev)
>         if (commit_registered)
>                 device_remove_group(&hdev->dev, &claw_commit_attr_group);
>
> +       /* gp_registered is false now, so no new mode event can be queued=
 */
> +       cancel_delayed_work_sync(&drvdata->mode_event);
> +
>         if (gp_registered)
>                 device_remove_group(&hdev->dev, &claw_gamepad_attr_group)=
;
>
> --
> 2.56.1
>
