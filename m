Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796466519;
	b=Zyt45U/FK8OtCfdxhbpyDU7jDqWcHYpDtbFBthVZCP61+j6OFXwRSGY72JMnB3Lf95Ou
	 cS8+ZxdHpQYA71sqL8p6lZ3MwXe5RUH20Z8PdMkiI788QphQWX+Uh+Vyd7wNYX+2H9LQG
	 Ei1kJpz2p2F9hdn/40a3p4qj6GDRLaaYCEVO5YlDC35W+PAfgMClNIMLamgg2fSs5YILr
	 GpXZN9rqatSrAUTRL7rUIed4hNvBAUwfzvg7oi9D7aLyY4keugToOTPxm/GRs3maUfzAC
	 jBKimShhF0t/tvx62B+vwMT5JadHtg6jXs0HYbrbP1BC8J3XFOQmHorHNOZuCrMflhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796466519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZoMI/A8XEY918ZwQD/jyOy+sAl94Tx0tL4hbbKMI22k=;
	b=k/dCrss8NsCcvBwdsGtICqcy3gJdYtrVHuVTTPGYbU+GOxLenOT82lRuW0nET5P08ro+
	 Qt6LhXET8l7SWBC7Soy/kMB7CWhA8fnjyQxJIbSMJ9yH5y5RHNkny08FJi7ARG3xfaIS4
	 0+ISY86twMddrZlNEkFauRdRttg/k8UpD7GxT3H1Wv1eePLgsqnsu0vHQOANzN33tAS7z
	 FzN6cPOJjIk7a+cExnWXV7ikkvQy0zS94JrX24Xm6HLffaRxupqDbyFSed6c3jwnjmFYd
	 56tYqBzR78Fq21eVsltULEntJkZVsebkxuzdb9G52NPNGLrEum8CxfbSo5srApmBUug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WM5k1Zly;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B16606A682
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 10:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B16606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WM5k1Zly
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a357b1c649so996684f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 02:28:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796466517; cv=none;
        d=google.com; s=arc-20260327;
        b=nV4Gu7Zd853cRhbISOXjtFFqFhnppX7fh2g0ABPQMMx+KtkQByfIKbwd0VwW59uK4B
         saBChwyfZ8A07pk/KuosBSPonFx4KsMGIJn4xX/8Kg4JIavYHX6YtOs6DlMF8+Ktsx4N
         9mQU+whMWfSmfKm2UZ7YJtUk6/E+UF3n7lZEOGhRr077l0+fxoAaAiShyTU8mdXAwMAA
         Wq10pOXySHlF2LlrovYUBSx2A74IlKTAGwYioEMUSGInAAF5WAcxpegO+fPzuduObF18
         nQMyeW2GQSiyZScPXtltWF7pq/mg4M1fNw9elt/SlkjyHjsTsic1qed9QrS03z82FJRJ
         e+Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=ZoMI/A8XEY918ZwQD/jyOy+sAl94Tx0tL4hbbKMI22k=;
        fh=hVj6GnwHY7OUQfSst7knrxx0V+uwyZX60DFM9viI6AI=;
        b=YKvEaejUEFfPvenq0ZPBbapJ0OM7L6IcIESqlnS5ABdj7Fr4V7yt7RQNFtctBWUWdo
         3zwhfphxtk0CUgRJNh7AG9Zq9Qlv/bpx3IanKzl+Gtk+GyAwSWD/cKShmwGJGcW5GOlX
         V1Wn69lOI6Kf4alK+f3OlYq8fzoTEpvnyicMnuvuUkvgOshtEffqKxT8FtHtFU7raHps
         6IMakHHDPwwUBA2Zz1M3X8ZGeIK7MoFibAZpIVCZdp+Glmxteeb5cRTYghdHWa/IvPpz
         C69yeZ725vkXzT0c101QelSCl3UFPTTP0RBFN8LY60mOwhI7rIYCTjO4X+VhJoqvzupn
         Z2jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796466517; x=1797071317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZoMI/A8XEY918ZwQD/jyOy+sAl94Tx0tL4hbbKMI22k=;
        b=WM5k1ZlyTBWQ6t0R1miHYTmex0kSgWHgbaExtDOE6MmmZ/kj54MFAugPDxQEJ7mKQr
         Sz4udjFCklqHGcu8zSvhNGHeZiei8VCFuKClNmthw8lBpPSeLdAIietTC6nem9PEJZsR
         deaaiqEekC0FtOhRiXk5xotUQvbNTpRZU8D/UbNrRs6m6yMo9Z1Iz7bFKoWsUlDIta93
         HYtOfrZMOIbI4zIzHBF/H2LIkS0tf8D/dtd99OVypetiflAPjA2W0kOWpQE0yVFzunat
         v9u1+hMViFjgz2zNzkI6/4EBIm/XkSCZlR7Go2t4y/ALboarim7Zq4+MH7xO6JO14njN
         4mfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796466517; x=1797071317;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZoMI/A8XEY918ZwQD/jyOy+sAl94Tx0tL4hbbKMI22k=;
        b=FDPqv/kNrWY4PgLX6lfN75swLezUfiGwys4vw/TR5bFGzbadHv1k7T6o7ZMkc97I8A
         wQJ1L5hOGAbCSwDHHjObnhPTcBQS3gt+gMH/BTm7YiQjPIK08D93EZDgdakVi2s/ykX8
         pkf7qL3ayDbwCbUthVYT6Fq41grNa9ZZ3SrcOUnUraovUEyeZ7vEViSb9zDsj/Jv4X8+
         BQeIGxAe0zr7l85S/2SQiV4F/qHiin82IIjbnKoB8UMh4JSEKO1vawsRSu2QyFrDKXBJ
         HeSkRlqruGddoFG1FRMhStNIFE06OMd1pfH7RlS4eQXllf4Bl9i2XEzQ98ne/KwAKdFu
         HQAw==
X-Forwarded-Encrypted: i=1; AL+hErFl3N+TsosIswWN/EYW/ibRoUCE8nERE7DJj8zaHS2EBJ9g3S/QW6MqnSnCd5S3YbhOpqxU5TQOchNqaDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxTKtGKlBoe0c2skWWPP4zfvLe0y2ir2kMPrRy76u3IblO84Cl
	62Ar6P5o5macwtUvEIcIrx3Fib4I5umRRr8xHX3uepJqfPbHkMs8ct8fPHZlQo3rwrHqPgq9xx8
	6IHvY7HVPtqllUE6xOn3LlMPs/q95YlA=
X-Gm-Gg: AZFdTZf4mHc8hqurawY1H3TDzhIJA0wsxUScbD7JiPIrDMzyt/q6dtLi6PijswhLeCS
	8yGQ0BsBOOTy1dKSNvdhbbBPKMn2BXbNhakOc7anH2oZ/EH2UIWwMLTvuofGnvLNC3E6RBzWJwW
	25Ah2z4LRfRtgj+nlEqfeUnaqhJnzKKjWMgmfOUWcj7mKbCLhrTUozq4JKjoUM+8XtZs5Q/27X6
	OPrrTf5cAiapZBYBvxvwOcjPJH35skhnSK2QYwB18yxPjvnseIiE2ok2r759eNBhwmXY06GGKm3
	lohtMGIKdbRzD7pgiyXdMRJISIgSlcA0Yu/QpeXz9+VIeRVVBheyMMgJiJeuRaN0NHAtM6C0ATr
	c63XmxxEBm5JaRcbLKwNDhwdLyMTIc/Yzd2ExwKZEWxB+bdpKrRNmCWXmj0zZZgDu0sDGC4wgf4
	zlzyPML1o2t2qwa30D0LX2WE4qiopEhTPlh0QiM54xQesZo9CI
X-Received: by 2002:adf:e00e:0:10b0:4a5:1789:90fe with SMTP id
 ffacd0b85a97d-4d1ea1d5fcfmr6278040f8f.32.1796466517128; Sat, 05 Dec 2026
 02:28:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yudi Kurniawan <yudikur245@gmail.com>
Date: Sat, 5 Dec 2026 17:28:25 +0700
X-Gm-Features: Aa3M54qP1VlA9IEHslFtcQcTUkNYaasPgGPs83Pj51VzP5xZS8IoTYgk0nQD4jM
Message-ID: <CABWqakMcXs1d8DQZ_Tascptkkjg2bP7te9zKObEFF=U5pOAjrA@mail.gmail.com>
Subject: [PATCH] media: dvb-core: stop the feeds that did start when a PES
 filter fails to start
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org, dwlsalmeida@gmail.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

dvb_dmxdev_filter_start() starts the feeds of a PES filter one by one.  A
filter can own several feeds: the one created for the filter PID plus any
feed added with DMX_ADD_PID.

If one of them fails to start, the error path calls
dvb_dmxdev_filter_stop() to undo what was already done.  That does not
work.  The function returns right away for any state below
DMXDEV_STATE_GO, and the state is below it at that point: either
dvb_dmxdev_feed_stop() already lowered it to DMXDEV_STATE_SET earlier in
the same dvb_dmxdev_filter_start() invocation, or the filter was never
running and the loop runs at DMXDEV_STATE_SET from the start.  The feeds
that did start are left running and the driver is never asked to stop
them.

The failing start is easy to reach.  dvb_demux allows a single decoder
feed per DMX_PES_* type, so a filter with a pes_type below DMX_PES_OTHER
and more than one PID fails on the second feed in dmx_ts_feed_set():

  fd =3D open("/dev/dvb/adapter0/demux0", O_RDWR);
  ioctl(fd, DMX_SET_PES_FILTER, {pid 0xfff, output DMX_OUT_TSDEMUX_TAP,
                                 pes_type DMX_PES_AUDIO2, flags 0});
  ioctl(fd, DMX_ADD_PID, {0x100});
  ioctl(fd, DMX_ADD_PID, {0x200});
  ioctl(fd, DMX_START);     /* returns -EINVAL, first feed keeps running */
  close(fd);

With vidtv the mux allocated by vidtv_start_feed() then leaks:

  BUG: memory leak
  unreferenced object 0xffff88800fba2c30 (size 16):
    backtrace:
      vidtv_psi_service_list_desc_init
      vidtv_nit_table_init
      vidtv_channel_si_init
      vidtv_mux_init
      vidtv_start_feed
      dmx_ts_feed_start_filtering
      dvb_dmxdev_start_feed
      dvb_dmxdev_filter_start

commit 9fa26c971ca3 ("media: dvb-core: fix feed leak on failed
DMX_ADD_PID") closed the case where the start fails inside
dvb_dmxdev_add_pid().  The start loop in dvb_dmxdev_filter_start() still
leaves the same kind of leak behind, so unwind it there.

Stop and release the feeds that did start in the error path itself, and
clear feed->ts whenever dvb_dmxdev_start_feed() releases a feed it failed
to set up, so that a later stop or release does not follow a dangling
pointer.  Skip feeds without a ts_feed in the stop and release loops for
the same reason.

Tested on 7.4-rc5 in QEMU, 2 vCPU, kmemleak enabled: before the patch the
sequence above makes DMX_START return -EINVAL and kmemleak reports the
leaked mux; with the patch applied the same sequence is clean and the
syzbot reproducer for the DMX_ADD_PID variant stays clean too.

The problem was located and the patch drafted with the help of an AI
coding assistant (Hermes, deepseek-v4-flash). The reproducer, the kernel
builds and every test run reported above were executed and checked by
hand. I could not identify the commit that introduced the error path, so
there is no Fixes tag.

Signed-off-by: Yudi Kurniawan <yudikur245@gmail.com>


 drivers/media/dvb-core/dmxdev.c | 34 +++++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

--- a/drivers/media/dvb-core/dmxdev.c
+++ b/drivers/media/dvb-core/dmxdev.c
@@ -490,8 +490,11 @@ static int dvb_dmxdev_feed_stop(struct
dmxdev_filter *dmxdevfilter)
                dmxdevfilter->feed.sec->stop_filtering(dmxdevfilter->feed.s=
ec);
                break;
        case DMXDEV_TYPE_PES:
-               list_for_each_entry(feed, &dmxdevfilter->feed.ts, next)
+               list_for_each_entry(feed, &dmxdevfilter->feed.ts, next) {
+                       if (!feed->ts)
+                               continue;
                        feed->ts->stop_filtering(feed->ts);
+               }
                break;
        default:
                return -EINVAL;
@@ -575,6 +578,8 @@ static int dvb_dmxdev_filter_stop(struct
dmxdev_filter *dmxdevfilter)
                dvb_dmxdev_feed_stop(dmxdevfilter);
                demux =3D dmxdevfilter->dev->demux;
                list_for_each_entry(feed, &dmxdevfilter->feed.ts, next) {
+                       if (!feed->ts)
+                               continue;
                        demux->release_ts_feed(demux, feed->ts);
                        feed->ts =3D NULL;
                }
@@ -652,12 +657,14 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmxde=
v,
        ret =3D tsfeed->set(tsfeed, feed->pid, ts_type, ts_pes, timeout);
        if (ret < 0) {
                dmxdev->demux->release_ts_feed(dmxdev->demux, tsfeed);
+               feed->ts =3D NULL;
                return ret;
        }

        ret =3D tsfeed->start_filtering(tsfeed);
        if (ret < 0) {
                dmxdev->demux->release_ts_feed(dmxdev->demux, tsfeed);
+               feed->ts =3D NULL;
                return ret;
        }

@@ -775,7 +782,20 @@ static int dvb_dmxdev_filter_start(struct
dmxdev_filter *filter)
                list_for_each_entry(feed, &filter->feed.ts, next) {
                        ret =3D dvb_dmxdev_start_feed(dmxdev, filter, feed)=
;
                        if (ret < 0) {
-                               dvb_dmxdev_filter_stop(filter);
+                               /*
+                                * The filter state is still DMXDEV_STATE_S=
ET
+                                * here: dvb_dmxdev_filter_stop() would bai=
l
+                                * out and leave the feeds that did start
+                                * running, so stop and release them here.
+                                */
+                               dvb_dmxdev_feed_stop(filter);
+                               list_for_each_entry(feed,
&filter->feed.ts, next) {
+                                       if (!feed->ts)
+                                               continue;
+
dmxdev->demux->release_ts_feed(dmxdev->demux,
+
feed->ts);
+                                       feed->ts =3D NULL;
+                               }
                                return ret;
                        }
                }

=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=
=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=
=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=
=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=
=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90=E2=95=90
